
import 'package:medicine_reminder/core/enums/does_status_enum.dart';
import 'package:medicine_reminder/features/home/data/models/home_medicines_model.dart';
import 'package:timezone/timezone.dart' as tz;

class MedicineDoseOccurrence {
  final int notificationId;
  final int medicineId;
  final int dailyDoseId;
  final String medicineName;
  final double doseAmount;
  final tz.TZDateTime scheduledDate;

  const MedicineDoseOccurrence({
    required this.notificationId,
    required this.medicineId,
    required this.dailyDoseId,
    required this.medicineName,
    required this.doseAmount,
    required this.scheduledDate,
  });
}

class MedicineNotificationScheduler {
  int generateNotificationId({
    required int dailyDoseId,
    required DateTime scheduledDate,
  }) {
    final year = scheduledDate.year.toString();
    final month = scheduledDate.month.toString().padLeft(2, '0');
    final day = scheduledDate.day.toString().padLeft(2, '0');
    final hour = scheduledDate.hour.toString().padLeft(2, '0');
    final minute = scheduledDate.minute.toString().padLeft(2, '0');

    final key = '$dailyDoseId-$year$month$day-$hour$minute';

    var hash = 0x811c9dc5;

    for (final codeUnit in key.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }

    return hash;
  }

  bool _wasDoseHandled({
    required HomeMedicineModel medicine,
    required int dailyDoseId,
    required DateTime scheduledDate,
    required String scheduledTime,
  }) {
    return medicine.doseHistories.any((history) {
      final sameDose = history.dailyDoseId == dailyDoseId;

      final sameDate =
          history.scheduledDate.year == scheduledDate.year &&
          history.scheduledDate.month == scheduledDate.month &&
          history.scheduledDate.day == scheduledDate.day;

      final sameTime = history.scheduledTime == scheduledTime;

      final alreadyHandled =
          history.status == DoesStatusEnum.taken ||
          history.status == DoesStatusEnum.skipped;

      return sameDose && sameDate && sameTime && alreadyHandled;
    });
  }

  List<MedicineDoseOccurrence> getUpcomingOccurrences({
    required HomeMedicineModel medicine,
    int maxDays = 365,
  }) {
    final schedule = medicine.schedule;

    if (schedule == null || !schedule.enableNotifications) {
      return [];
    }

    final now = tz.TZDateTime.now(tz.local);

    final startDate = schedule.startDate;
    final endDate = schedule.endDate;

    final firstDate = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
    );

    final today = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final effectiveStart = firstDate.isAfter(today) ? firstDate : today;

    final occurrences = <MedicineDoseOccurrence>[];

    for (int i = 0; i < maxDays; i++) {
      final date = effectiveStart.add(Duration(days: i));

      if (endDate != null) {
        final lastDate = DateTime(
          endDate.year,
          endDate.month,
          endDate.day,
        );

        if (date.isAfter(lastDate)) {
          break;
        }
      }

      // Saturday = 0, Sunday = 1, ..., Friday = 6.
      final dayIndex = (date.weekday + 1) % 7;

      if (!schedule.selectedDays.contains(dayIndex)) {
        continue;
      }

      for (final dailyDose in medicine.dailyDoses) {
        final dailyDoseId = dailyDose.id;

        if (dailyDose.dayOfWeek != dayIndex || dailyDoseId == null) {
          continue;
        }

        for (final doseTime in schedule.doseTimes) {
          final parts = doseTime.split(':');

          if (parts.length != 2) {
            continue;
          }

          final hour = int.tryParse(parts[0]);
          final minute = int.tryParse(parts[1]);

          if (hour == null ||
              minute == null ||
              hour < 0 ||
              hour > 23 ||
              minute < 0 ||
              minute > 59) {
            continue;
          }

          final scheduledDate = tz.TZDateTime(
            tz.local,
            date.year,
            date.month,
            date.day,
            hour,
            minute,
          );

          // Skip doses already marked as taken or skipped.
          // Missed doses are not excluded by this condition.
          if (_wasDoseHandled(
            medicine: medicine,
            dailyDoseId: dailyDoseId,
            scheduledDate: scheduledDate,
            scheduledTime: doseTime,
          )) {
            continue;
          }

          // Ignore doses more than 30 minutes late.
          if (scheduledDate.isBefore(now) &&
              now.difference(scheduledDate) >
                  const Duration(minutes: 30)) {
            continue;
          }

          final notificationDate = scheduledDate.isAfter(now)
              ? scheduledDate
              : now.add(const Duration(seconds: 5));

          occurrences.add(
            MedicineDoseOccurrence(
              notificationId: generateNotificationId(
                dailyDoseId: dailyDoseId,
                scheduledDate: scheduledDate,
              ),
              medicineId: medicine.medicine.id!,
              dailyDoseId: dailyDoseId,
              medicineName: medicine.medicine.name!,
              doseAmount: dailyDose.doseAmount,
              scheduledDate: notificationDate,
            ),
          );
        }
      }
    }

    occurrences.sort(
      (a, b) => a.scheduledDate.compareTo(b.scheduledDate),
    );

    return occurrences;
  }
}

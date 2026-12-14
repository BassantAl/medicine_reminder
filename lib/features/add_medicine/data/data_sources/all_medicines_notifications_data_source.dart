
import 'package:medicine_reminder/core/database/app_database.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/daily_does_model.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/does_schedule_model.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/medicine_model.dart';
import 'package:medicine_reminder/features/home/data/models/dose_history_model.dart';
import 'package:medicine_reminder/features/home/data/models/home_medicines_model.dart';

class AllMedicinesNotificationsDataSource {
  final AppDatabase database;

  AllMedicinesNotificationsDataSource({
    required this.database,
  });

  Future<List<HomeMedicineModel>> getAllMedicinesForNotifications() async {
    final db = await database.database;

    final result = await db.rawQuery('''
      SELECT
        Medicine.id AS medicineId,
        Medicine.name,
        Medicine.foodInstruction,
        Medicine.notes,

        DoesSchedule.id AS scheduleId,
        DoesSchedule.medicineId,
        DoesSchedule.frequency,
        DoesSchedule.selectedDays,
        DoesSchedule.doseTimes,
        DoesSchedule.startDate,
        DoesSchedule.endDate,
        DoesSchedule.enableNotifications,

        DailyDoes.id AS dailyDoseId,
        DailyDoes.scheduleId,
        DailyDoes.dayOfWeek,
        DailyDoes.doseAmount,

        DoseHistory.id AS doseHistoryId,
        DoseHistory.dailyDoseId AS historyDailyDoseId,
        DoseHistory.scheduledDate,
        DoseHistory.scheduledTime,
        DoseHistory.status AS doseStatus

      FROM Medicine

      LEFT JOIN DoesSchedule
        ON Medicine.id = DoesSchedule.medicineId

      LEFT JOIN DailyDoes
        ON DoesSchedule.id = DailyDoes.scheduleId

      LEFT JOIN DoseHistory
        ON DailyDoes.id = DoseHistory.dailyDoseId

      ORDER BY Medicine.id ASC, DailyDoes.dayOfWeek ASC
    ''');

    if (result.isEmpty) return [];

    final groupedResults = <int, List<Map<String, Object?>>>{};

    for (final row in result) {
      final medicineId = row['medicineId'] as int;

      groupedResults.putIfAbsent(
        medicineId,
        () => [],
      ).add(row);
    }

    return groupedResults.values
        .map(_buildHomeMedicineModel)
        .toList();
  }

  HomeMedicineModel _buildHomeMedicineModel(
    List<Map<String, Object?>> result,
  ) {
    final medicine = MedicineModel.fromMap(
      data: result.first,
    );

    final schedule = result.first['scheduleId'] == null
        ? null
        : DoesScheduleModel.fromMap(
            data: result.first,
          );

    final dailyDoses = <int, DailyDoesModel>{};
    final doseHistories = <int, DoseHistoryModel>{};

    for (final item in result) {
      final dailyDoseId = item['dailyDoseId'] as int?;

      if (dailyDoseId != null) {
        dailyDoses.putIfAbsent(
          dailyDoseId,
          () => DailyDoesModel.fromMap(data: item),
        );
      }

      final historyId = item['doseHistoryId'] as int?;

      if (historyId != null) {
        doseHistories.putIfAbsent(
          historyId,
          () => DoseHistoryModel.fromMap(
            data: {
              'id': historyId,
              'dailyDoseId': item['historyDailyDoseId'],
              'scheduledDate': item['scheduledDate'],
              'scheduledTime': item['scheduledTime'],
              'status': item['doseStatus'],
            },
          ),
        );
      }
    }

    final filteredDailyDoses = schedule == null
        ? <DailyDoesModel>[]
        : dailyDoses.values
            .where(
              (dose) => schedule.selectedDays.contains(dose.dayOfWeek),
            )
            .toList();

    return HomeMedicineModel(
      medicine: medicine,
      schedule: schedule,
      dailyDoses: filteredDailyDoses,
      doseHistories: doseHistories.values.toList(),
    );
  }
}


import 'package:medicine_reminder/core/database/app_database.dart';
import 'package:medicine_reminder/core/enums/does_status_enum.dart';
import 'package:medicine_reminder/features/home/data/models/dose_history_model.dart';
import 'package:sqflite/sqflite.dart';

class DoseHistoryLocalDataSource {
  final AppDatabase appDatabase;

  DoseHistoryLocalDataSource({
    required this.appDatabase,
  });

  Future<void> manageDoesHistory({
    required int dailyDoseId,
    required DateTime date,
    required String doseTime,
    required DoesStatusEnum status,
  }) async {
    final db = await appDatabase.database;

    final formattedDate = _formatDate(date);

    final doseHistory = DoseHistoryModel(
      dailyDoseId: dailyDoseId,
      scheduledDate: date,
      scheduledTime: doseTime,
      status: status,
    );

    await db.transaction((txn) async {
      final existingRecords = await txn.query(
        'DoseHistory',
        where: '''
          dailyDoseId = ?
          AND scheduledDate = ?
          AND scheduledTime = ?
        ''',
        whereArgs: [
          dailyDoseId,
          formattedDate,
          doseTime,
        ],
        limit: 1,
      );

      if (existingRecords.isNotEmpty) {
        await txn.update(
          'DoseHistory',
          {
            'status': status.name,
          },
          where: 'id = ?',
          whereArgs: [
            existingRecords.first['id'],
          ],
        );
      } else {
        final data = doseHistory.toMap();

        await txn.insert(
          'DoseHistory',
          data,
        );
      }
    });
  }

  String _formatDate(DateTime date) {

    return '${date.year}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  Future<bool> markDoseAsMissedIfNeeded({
  required int dailyDoseId,
  required DateTime date,
  required String doseTime,
}) async {
  final db = await appDatabase.database;

  final parts = doseTime.split(':');

  if (parts.length != 2) return false;

  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);

  if (hour == null ||
      minute == null ||
      hour < 0 ||
      hour > 23 ||
      minute < 0 ||
      minute > 59) {
    return false;
  }

  final scheduledDateTime = DateTime(
    date.year,
    date.month,
    date.day,
    hour,
    minute,
  );

  final missedDateTime = scheduledDateTime.add(
    const Duration(minutes: 30),
  );

  if (DateTime.now().isBefore(missedDateTime)) {
    return false;
  }

  final formattedDate = _formatDate(date);

  return db.transaction((txn) async {
    final existingRecords = await txn.query(
      'DoseHistory',
      where: '''
        dailyDoseId = ?
        AND scheduledDate = ?
        AND scheduledTime = ?
      ''',
      whereArgs: [
        dailyDoseId,
        formattedDate,
        doseTime,
      ],
      limit: 1,
    );

    if (existingRecords.isNotEmpty) {
      final existingStatus = existingRecords.first['status'];

      if (existingStatus == DoesStatusEnum.pending.name) {
        await txn.update(
          'DoseHistory',
          {'status': DoesStatusEnum.missed.name},
          where: 'id = ?',
          whereArgs: [existingRecords.first['id']],
        );

        return true;
      }

      return false;
    }

    final missedHistory = DoseHistoryModel(
      dailyDoseId: dailyDoseId,
      scheduledDate: date,
      scheduledTime: doseTime,
      status: DoesStatusEnum.missed,
    );

    await txn.insert(
      'DoseHistory',
      missedHistory.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );

    return true;
  });
}
}
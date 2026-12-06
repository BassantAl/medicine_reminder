
import 'package:medicine_reminder/core/database/app_database.dart';
import 'package:medicine_reminder/core/enums/does_status_enum.dart';

class AnalyticsLocalDataSource {
  final AppDatabase appDatabase;

  AnalyticsLocalDataSource({
    required this.appDatabase,
  });

  Future<Map<String, int>> getWeeklyStatistics({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final db = await appDatabase.database;

    final result = await db.rawQuery(
      '''
      SELECT status, COUNT(*) AS total
      FROM DoseHistory
      WHERE scheduledDate >= ?
        AND scheduledDate <= ?
        AND status IN (?, ?)
      GROUP BY status
      ''',
      [
        _formatDate(startDate),
        _formatDate(endDate),
        DoesStatusEnum.taken.name,
        DoesStatusEnum.missed.name,
      ],
    );

    final statistics = {
      'taken': 0,
      'missed': 0,
    };

    for (final row in result) {
      final status = row['status'] as String;
      statistics[status] = row['total'] as int;
    }

    return statistics;
  }

  Future<List<Map<String, dynamic>>> getDailyStatistics({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final db = await appDatabase.database;

    final result = await db.rawQuery(
      '''
      SELECT scheduledDate, status, COUNT(*) AS total
      FROM DoseHistory
      WHERE scheduledDate >= ?
        AND scheduledDate <= ?
        AND status IN (?, ?)
      GROUP BY scheduledDate, status
      ORDER BY scheduledDate
      ''',
      [
        _formatDate(startDate),
        _formatDate(endDate),
        DoesStatusEnum.taken.name,
        DoesStatusEnum.missed.name,
      ],
    );

    return result;
  }

  Future<List<Map<String, dynamic>>> getMedicinePerformance({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final db = await appDatabase.database;

    final result = await db.rawQuery(
      '''
      SELECT
        Medicine.id AS medicineId,
        Medicine.name AS medicineName,
        SUM(CASE WHEN DoseHistory.status = ? THEN 1 ELSE 0 END) AS taken,
        SUM(CASE WHEN DoseHistory.status = ? THEN 1 ELSE 0 END) AS missed
      FROM DoseHistory
      INNER JOIN DailyDoes
        ON DoseHistory.dailyDoseId = DailyDoes.id
      INNER JOIN DoesSchedule
        ON DailyDoes.scheduleId = DoesSchedule.id
      INNER JOIN Medicine
        ON DoesSchedule.medicineId = Medicine.id
      WHERE DoseHistory.scheduledDate >= ?
        AND DoseHistory.scheduledDate <= ?
        AND DoseHistory.status IN (?, ?)
      GROUP BY Medicine.id, Medicine.name
      ''',
      [
        DoesStatusEnum.taken.name,
        DoesStatusEnum.missed.name,
        _formatDate(startDate),
        _formatDate(endDate),
        DoesStatusEnum.taken.name,
        DoesStatusEnum.missed.name,
      ],
    );

    return result;
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

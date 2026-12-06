
import 'package:dartz/dartz.dart';

import 'package:medicine_reminder/core/errors/failure.dart';
import 'package:medicine_reminder/features/analytics/data/data_sources/analytics_local_data_source.dart';
import 'package:medicine_reminder/features/analytics/data/models/analytics_model.dart';
import 'package:medicine_reminder/features/analytics/data/models/weekly_statistics_model.dart';
import 'package:medicine_reminder/features/analytics/data/models/daily_statistics_model.dart';
import 'package:medicine_reminder/features/analytics/data/models/medicine_performance_model.dart';
import 'package:medicine_reminder/features/analytics/domain/repos/analytics_repo.dart';

class AnalyticsRepoImpl implements AnalyticsRepo {
  final AnalyticsLocalDataSource localDataSource;

  AnalyticsRepoImpl({
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, AnalyticsModel>> getWeeklyAnalytics({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final weeklyData =
          await localDataSource.getWeeklyStatistics(
        startDate: startDate,
        endDate: endDate,
      );

      final dailyData =
          await localDataSource.getDailyStatistics(
        startDate: startDate,
        endDate: endDate,
      );

      final medicineData =
          await localDataSource.getMedicinePerformance(
        startDate: startDate,
        endDate: endDate,
      );

      final weeklyStatistics = WeeklyStatisticsModel(
        taken: weeklyData['taken'] ?? 0,
        missed: weeklyData['missed'] ?? 0,
      );

      final dailyStatistics = _buildDailyStatistics(
        startDate: startDate,
        dailyData: dailyData,
      );

      final medicinePerformance = medicineData
          .map(MedicinePerformanceModel.fromMap)
          .toList();

      return Right(
        AnalyticsModel(
          weeklyStatistics: weeklyStatistics,
          dailyStatistics: dailyStatistics,
          medicinePerformance: medicinePerformance,
        ),
      );
    } catch (e) {
      return Left(
        Failure(errorMessage: e.toString()),
      );
    }
  }

  List<DailyStatisticsModel> _buildDailyStatistics({
    required DateTime startDate,
    required List<Map<String, dynamic>> dailyData,
  }) {
    final result = <DailyStatisticsModel>[];

    for (int i = 0; i < 7; i++) {
      final date = DateTime(
        startDate.year,
        startDate.month,
        startDate.day + i,
      );

      final dateString = _formatDate(date);

      final rows = dailyData.where(
        (row) => row['scheduledDate'] == dateString,
      ).toList();

      result.add(
        DailyStatisticsModel.fromRows(
          date: date,
          rows: rows,
        ),
      );
    }

    return result;
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

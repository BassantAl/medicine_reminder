
import 'package:medicine_reminder/features/analytics/data/models/daily_statistics_model.dart';
import 'package:medicine_reminder/features/analytics/data/models/medicine_performance_model.dart';
import 'package:medicine_reminder/features/analytics/data/models/weekly_statistics_model.dart';

class AnalyticsModel {
  final WeeklyStatisticsModel weeklyStatistics;
  final List<DailyStatisticsModel> dailyStatistics;
  final List<MedicinePerformanceModel> medicinePerformance;

  const AnalyticsModel({
    required this.weeklyStatistics,
    required this.dailyStatistics,
    required this.medicinePerformance,
  });
}

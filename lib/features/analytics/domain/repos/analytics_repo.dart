
import 'package:dartz/dartz.dart';
import 'package:medicine_reminder/core/errors/failure.dart';
import 'package:medicine_reminder/features/analytics/data/models/analytics_model.dart';

abstract class AnalyticsRepo {
  Future<Either<Failure, AnalyticsModel>> getWeeklyAnalytics({
    required DateTime startDate,
    required DateTime endDate,
  });
}

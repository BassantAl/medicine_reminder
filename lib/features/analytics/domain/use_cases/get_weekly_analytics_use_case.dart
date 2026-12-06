
import 'package:dartz/dartz.dart';

import 'package:medicine_reminder/core/errors/failure.dart';
import 'package:medicine_reminder/features/analytics/data/models/analytics_model.dart';
import 'package:medicine_reminder/features/analytics/domain/repos/analytics_repo.dart';

class GetWeeklyAnalyticsUseCase {
  final AnalyticsRepo analyticsRepo;

  GetWeeklyAnalyticsUseCase({
    required this.analyticsRepo,
  });

  Future<Either<Failure, AnalyticsModel>> call({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return analyticsRepo.getWeeklyAnalytics(
      startDate: startDate,
      endDate: endDate,
    );
  }
}

import 'package:bloc/bloc.dart';
import 'package:medicine_reminder/features/analytics/data/models/analytics_model.dart';
import 'package:medicine_reminder/features/analytics/domain/use_cases/get_weekly_analytics_use_case.dart';
import 'package:meta/meta.dart';

part 'analytics_state.dart';

class AnalyticsCubit extends Cubit<AnalyticsState> {
  final GetWeeklyAnalyticsUseCase getWeeklyAnalyticsUseCase;

  AnalyticsCubit({
    required this.getWeeklyAnalyticsUseCase,
  }) : super(AnalyticsInitial());

  Future<void> getWeeklyAnalytics({
    DateTime? date,
  }) async {
    emit(AnalyticsLoading());

    final selectedDate = date ?? DateTime.now();

    // Saturday is the first day of the week.
    final daysFromSaturday =
        (selectedDate.weekday + 1) % 7;

    final startDate = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day - daysFromSaturday,
    );

    final endDate = startDate.add(
      const Duration(days: 6),
    );

    final result = await getWeeklyAnalyticsUseCase(
      startDate: startDate,
      endDate: endDate,
    );

    result.fold(
      (failure) {
        emit(
          AnalyticsFailure(failure.errorMessage),
        );
      },
      (analytics) {
        emit(
          AnalyticsSuccess(analytics),
        );
      },
    );
  }
}

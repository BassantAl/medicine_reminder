part of 'analytics_cubit.dart';
@immutable
sealed class AnalyticsState {}

class AnalyticsInitial extends AnalyticsState {}

class AnalyticsLoading extends AnalyticsState {}

class AnalyticsSuccess extends AnalyticsState {
  final AnalyticsModel analytics;

  AnalyticsSuccess(this.analytics);
}

class AnalyticsFailure extends AnalyticsState {
  final String errorMessage;

  AnalyticsFailure(this.errorMessage);
}

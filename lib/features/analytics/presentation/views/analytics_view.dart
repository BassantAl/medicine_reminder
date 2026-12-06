import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/di/service_locator.dart';
import 'package:medicine_reminder/features/analytics/presentation/manager/cubit/analytics_cubit.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/analytics_view_body.dart';

class AnalyticsView extends StatelessWidget {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AnalyticsCubit>()..getWeeklyAnalytics(),
      child: const Scaffold(body: SafeArea(child: AnalyticsViewBody())),
    );
  }
}

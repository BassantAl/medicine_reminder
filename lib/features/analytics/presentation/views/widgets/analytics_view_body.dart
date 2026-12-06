
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:medicine_reminder/features/analytics/presentation/manager/cubit/analytics_cubit.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/medication_summary.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/medicine_performance_list.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/weekly_chart.dart';


class AnalyticsViewBody extends StatelessWidget {
  const AnalyticsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalyticsCubit, AnalyticsState>(
      builder: (context, state) {
        if (state is AnalyticsLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is AnalyticsFailure) {
          return Center(
            child: Text(state.errorMessage),
          );
        }

        if (state is AnalyticsSuccess) {
          final analytics = state.analytics;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16 ,vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MedicationSummary(
                    taken: analytics.weeklyStatistics.taken,
                    missed: analytics.weeklyStatistics.missed,
                  ),
                  const SizedBox(height: 24),

                  WeeklyChart(
                    dailyStatistics: analytics.dailyStatistics,
                  ),
                  const SizedBox(height: 24),

                  MedicinePerformanceList(
                    medicines: analytics.medicinePerformance,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

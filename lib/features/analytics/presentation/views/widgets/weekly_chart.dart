import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicine_reminder/core/theme/app_decoration.dart';
import 'package:medicine_reminder/core/theme/medicine_status_colors.dart';
import 'package:medicine_reminder/features/analytics/data/models/daily_statistics_model.dart';
import 'package:medicine_reminder/core/theme/app_styles.dart';
import 'package:medicine_reminder/generated/l10n.dart';

class WeeklyChart extends StatelessWidget {
  const WeeklyChart({super.key, required this.dailyStatistics});

  final List<DailyStatisticsModel> dailyStatistics;

  @override
  Widget build(BuildContext context) {
    final localization = S.of(context);
    final colors = Theme.of(context).extension<MedicineStatusColors>()!;

    final maxCount = dailyStatistics.fold<int>(
      0,
      (previous, day) => math.max(previous, day.taken + day.missed),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: AppDecoration.boxDecoration(context: context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localization.weeklyChart,
            style: AppStyles.bold22(context: context),
          ),
          const SizedBox(height: 20),

          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: dailyStatistics.map((day) {

                final takenHeight = maxCount == 0
                    ? 0.0
                    : (day.taken / maxCount) * 100;

                final missedHeight = maxCount == 0
                    ? 0.0
                    : (day.missed / maxCount) * 100;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: takenHeight,
                              width: 12,
                              decoration: BoxDecoration(
                                color: colors.taken,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(4),
                                ),
                              ),
                            ),
                            Container(
                              height: missedHeight,
                              width: 12,
                              decoration: BoxDecoration(
                                color: colors.missed,
                                borderRadius: const BorderRadius.vertical(
                                  bottom: Radius.circular(4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        DateFormat('E').format(day.date),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _ChartLegend(color: colors.taken, title: localization.taken),
              const SizedBox(width: 20),
              _ChartLegend(color: colors.missed, title: localization.missed),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  const _ChartLegend({required this.color, required this.title});

  final Color color;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(title),
      ],
    );
  }
}

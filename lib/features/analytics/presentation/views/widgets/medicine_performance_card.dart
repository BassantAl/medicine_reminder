
import 'package:flutter/material.dart';

import 'package:medicine_reminder/core/theme/app_decoration.dart';
import 'package:medicine_reminder/core/theme/medicine_status_colors.dart';
import 'package:medicine_reminder/features/analytics/data/models/medicine_performance_model.dart';

class MedicinePerformanceCard extends StatelessWidget {
  const MedicinePerformanceCard({
    super.key,
    required this.medicine,
  });

  final MedicinePerformanceModel medicine;

  @override
  Widget build(BuildContext context) {
    final percentage = medicine.adherencePercentage;
    final colors = Theme.of(context).extension<MedicineStatusColors>()!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: AppDecoration.boxDecoration(context: context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  medicine.medicineName,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                '${percentage.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percentage / 100,
              minHeight: 8,
              backgroundColor: colors.missed.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                colors.taken,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

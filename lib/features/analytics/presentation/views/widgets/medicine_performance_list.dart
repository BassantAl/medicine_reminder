
import 'package:flutter/material.dart';

import 'package:medicine_reminder/core/theme/app_styles.dart';
import 'package:medicine_reminder/features/analytics/data/models/medicine_performance_model.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/medicine_performance_card.dart';
import 'package:medicine_reminder/generated/l10n.dart';

class MedicinePerformanceList extends StatelessWidget {
  const MedicinePerformanceList({
    super.key,
    required this.medicines,
  });

  final List<MedicinePerformanceModel> medicines;

  @override
  Widget build(BuildContext context) {
    final localization = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localization.medicinePerformance,
          style: AppStyles.bold22(context: context),
        ),
        const SizedBox(height: 12),

        if (medicines.isEmpty)
          Center(
            child: Text(localization.noDataAvailable),
          )
        else
          ...medicines.map(
            (medicine) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: MedicinePerformanceCard(
                medicine: medicine,
              ),
            ),
          ),
      ],
    );
  }
}


import 'package:flutter/material.dart';

import 'package:medicine_reminder/core/theme/app_styles.dart';
import 'package:medicine_reminder/core/theme/medicine_status_colors.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/medication_summary_card.dart';
import 'package:medicine_reminder/generated/l10n.dart';

class MedicationSummary extends StatelessWidget {
  const MedicationSummary({
    super.key,
    required this.taken,
    required this.missed,
  });

  final int taken;
  final int missed;

  @override
  Widget build(BuildContext context) {
    final localization = S.of(context);
    final theme = Theme.of(context).extension<MedicineStatusColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localization.medicationSummary,
          style: AppStyles.bold22(context: context),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: MedicationSummaryCard(
                title: localization.taken,
                count: taken,
                icon: Icons.check_circle_outline,
                iconColor: theme.taken,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: MedicationSummaryCard(
                title: localization.missed,
                count: missed,
                icon: Icons.cancel_outlined,
                iconColor: theme.missed,
              ),
            ),
          ],
        ),
      ],
    );
  }
}


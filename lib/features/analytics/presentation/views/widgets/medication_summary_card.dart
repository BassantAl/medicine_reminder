
import 'package:flutter/material.dart';

import 'package:medicine_reminder/core/theme/app_decoration.dart';
import 'package:medicine_reminder/core/theme/app_styles.dart';
import 'package:medicine_reminder/generated/l10n.dart';

class MedicationSummaryCard extends StatelessWidget {
  const MedicationSummaryCard({
    super.key,
    this.icon,
    this.iconColor,
    required this.title,
    required this.count,
  });

  final IconData? icon;
  final Color? iconColor;
  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final localization = S.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: AppDecoration.boxDecoration(context: context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 26, color: iconColor),
          const SizedBox(height: 5),
          Text(
            count.toString(),
            style: AppStyles.bold42(context: context),
          ),
          const SizedBox(height: 5),
          Text(title),
          Text(localization.thisWeek),
        ],
      ),
    );
  }
}

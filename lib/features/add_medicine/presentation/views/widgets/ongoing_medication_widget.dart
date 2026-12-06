
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/features/add_medicine/presentation/manager/cubit/add_medicine_cubit.dart';
import 'package:medicine_reminder/features/add_medicine/presentation/views/widgets/custom_date_widget.dart';
import 'package:medicine_reminder/features/edit_medicine/presentation/manager/update_medicine_cubit/update_medicine_cubit.dart';
import 'package:medicine_reminder/generated/l10n.dart';

class OngoingMedicationWidget extends StatelessWidget {
  const OngoingMedicationWidget({
    super.key,
    required this.isEdit,
  });

  final bool isEdit;

  void _onChanged(BuildContext context, bool value) {
    if (isEdit) {
      final cubit = context.read<UpdateMedicineCubit>();

      if (value) {
        cubit.updateEndDate(null);
      } else {
        final today = DateUtils.dateOnly(DateTime.now());
        final startDate = DateUtils.dateOnly(cubit.startDate);

        cubit.updateEndDate(
          today.isBefore(startDate) ? startDate : today,
        );
      }
    } else {
      final cubit = context.read<AddMedicineCubit>();

      if (value) {
        cubit.updateEndDate(null);
      } else {
        final today = DateUtils.dateOnly(DateTime.now());
        final startDate = DateUtils.dateOnly(cubit.startDate);

        cubit.updateEndDate(
          today.isBefore(startDate) ? startDate : today,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isEdit) {
      return BlocBuilder<UpdateMedicineCubit, UpdateMedicineState>(
        builder: (context, state) {
          final isOngoing =
              context.read<UpdateMedicineCubit>().endDate == null;

          return _buildContent(context, isOngoing);
        },
      );
    }

    return BlocBuilder<AddMedicineCubit, AddMedicineState>(
      builder: (context, state) {
        final isOngoing =
            context.read<AddMedicineCubit>().endDate == null;

        return _buildContent(context, isOngoing);
      },
    );
  }

  Widget _buildContent(BuildContext context, bool isOngoing) {
    final localization = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          title: Text(localization.ongoingMedication),
          subtitle: Text(localization.noPlannedEndDate),
          trailing: Switch(
            value: isOngoing,
            onChanged: (value) => _onChanged(context, value),
          ),
        ),

        if (!isOngoing)
          CustomDateWidget(
            title: localization.endDate,
            isStartDate: false,
            isEdit: isEdit,
          ),
      ],
    );
  }
}

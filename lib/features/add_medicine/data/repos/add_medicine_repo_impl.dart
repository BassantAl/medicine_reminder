import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import 'package:medicine_reminder/core/errors/failure.dart';
import 'package:medicine_reminder/core/services/notification_service.dart';
import 'package:medicine_reminder/core/services/shared_refernces_singletone.dart';

import 'package:medicine_reminder/features/add_medicine/data/data_sources/all_medicines_notifications_data_source.dart';
import 'package:medicine_reminder/features/add_medicine/data/data_sources/medicine_local_data_source.dart';
import 'package:medicine_reminder/features/add_medicine/data/medicine_notification_scheduler.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/daily_does_model.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/does_schedule_model.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/medicine_model.dart';
import 'package:medicine_reminder/features/add_medicine/domain/repos/add_medicine_repo.dart';

import 'package:medicine_reminder/generated/l10n.dart';

class AddMedicineRepoImpl implements AddMedicineRepo {
  final MedicineLocalDataSource medicineLocalDataSource;
  final AllMedicinesNotificationsDataSource allMedicinesNotificationsDataSource;
  final MedicineNotificationScheduler notificationScheduler;
  final NotificationService notificationService;

  AddMedicineRepoImpl({
    required this.medicineLocalDataSource,
    required this.allMedicinesNotificationsDataSource,
    required this.notificationScheduler,
    required this.notificationService,
  });

  @override
  Future<Either<Failure, int>> addMedicine({
    required MedicineModel medicineModel,
    required DoesScheduleModel doesScheduleModel,
    required List<DailyDoesModel> dailyDoses,
  }) async {
    try {
      final medicineId = await medicineLocalDataSource.saveMedicine(
        medicineModel: medicineModel,
        doesScheduleModel: doesScheduleModel,
        dailyDoses: dailyDoses,
      );

      try {
        final allMedicines = await allMedicinesNotificationsDataSource
            .getAllMedicinesForNotifications();

        for (final item in allMedicines) {
          await notificationService.cancelMedicineNotificationsById(
            medicineId: item.medicine.id!,
          );
        }

        final languageCode =
            SharedReferncesSingletone.getString(key: 'app_locale') ?? 'ar';

        final localization = await S.delegate.load(Locale(languageCode));

        final allOccurrences = allMedicines
            .expand(
              (item) =>
                  notificationScheduler.getUpcomingOccurrences(medicine: item),
            )
            .toList();

        allOccurrences.sort(
          (a, b) => a.scheduledDate.compareTo(b.scheduledDate),
        );

        final upcomingOccurrences = allOccurrences.take(64).toList();

        await notificationService.scheduleMedicineNotifications(
          occurrences: upcomingOccurrences,
          title: localization.medicineNotificationTitle,
          bodyBuilder: (occurrence) {
            return localization.medicineNotificationBody(
              occurrence.medicineName,
              occurrence.doseAmount.toString(),
            );
          },
        );
      } catch (e) {
        // The medicine is already saved.
        // A notification failure should not fail the add operation.
      }

      return right(medicineId);
    } catch (e) {
      return left(Failure(errorMessage: e.toString()));
    }
  }
}

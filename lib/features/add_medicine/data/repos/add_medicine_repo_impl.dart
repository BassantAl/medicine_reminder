
import 'dart:developer';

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
  final AllMedicinesNotificationsDataSource
      allMedicinesNotificationsDataSource;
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
      // 1. Save medicine in database.
      final medicineId = await medicineLocalDataSource.saveMedicine(
        medicineModel: medicineModel,
        doesScheduleModel: doesScheduleModel,
        dailyDoses: dailyDoses,
      );

      log('Medicine saved successfully. ID: $medicineId');

      try {
        // 2. Get all medicines with their schedules and dose histories.
        final allMedicines = await allMedicinesNotificationsDataSource
            .getAllMedicinesForNotifications();

        log('All medicines count: ${allMedicines.length}');

        // 3. Cancel previous notifications for all medicines.
        for (final item in allMedicines) {
          await notificationService.cancelMedicineNotificationsById(
            medicineId: item.medicine.id!,
          );
        }

        log('Previous medicine notifications cancelled.');

        // 4. Load app localization.
        final languageCode =
            SharedReferncesSingletone.getString(key: 'app_locale') ?? 'ar';

        final localization = await S.delegate.load(
          Locale(languageCode),
        );

        // 5. Generate upcoming occurrences.
        final allOccurrences = allMedicines
            .expand(
              (item) => notificationScheduler.getUpcomingOccurrences(
                medicine: item,
              ),
            )
            .toList();

        log('Occurrences count: ${allOccurrences.length}');

        for (final occurrence in allOccurrences) {
          log(
            'Medicine: ${occurrence.medicineName}, '
            'ID: ${occurrence.notificationId}, '
            'Scheduled: ${occurrence.scheduledDate}',
          );
        }

        // 6. Sort occurrences by scheduled date.
        allOccurrences.sort(
          (a, b) => a.scheduledDate.compareTo(b.scheduledDate),
        );

        // 7. Keep Android/iOS pending notifications within the limit.
        final upcomingOccurrences = allOccurrences.take(64).toList();

        log(
          'Occurrences selected for scheduling: '
          '${upcomingOccurrences.length}',
        );

        // 8. Schedule notifications.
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

        log('Medicine notifications scheduling completed.');

        // 9. Check pending notifications.
        final pendingNotifications =
            await notificationService.getPendingNotifications();

        log('Pending notifications: ${pendingNotifications.length}');

        for (final notification in pendingNotifications) {
          log(
            'Pending ID: ${notification.id}, '
            'Title: ${notification.title}, '
            'Payload: ${notification.payload}',
          );
        }
      } catch (e, stackTrace) {
        log(
          'Notification scheduling error: $e',
          stackTrace: stackTrace,
        );
      }

      return right(medicineId);
    } catch (e, stackTrace) {
      log(
        'Add medicine error: $e',
        stackTrace: stackTrace,
      );

      return left(
        Failure(errorMessage: e.toString()),
      );
    }
  }
}

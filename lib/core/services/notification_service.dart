import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:medicine_reminder/features/add_medicine/data/medicine_notification_scheduler.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    tz_data.initializeTimeZones();
    final timezoneInfo = await FlutterTimezone.getLocalTimezone();
    final location = tz.getLocation(timezoneInfo.identifier);
    tz.setLocalLocation(location);

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _notifications.initialize(settings: initializationSettings);
  }

  Future<bool> requestPermissions() async {
    final androidImplementation = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidImplementation != null) {
      final result = await androidImplementation
          .requestNotificationsPermission();
      return result ?? false;
    }
    final iosImplementation = _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosImplementation != null) {
      final result = await iosImplementation.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return result ?? false;
    }
    return false;
  }

  NotificationDetails getNotificationDetails() {
    const androidDetails = AndroidNotificationDetails(
      'medicine_reminders',
      'Medicine Reminders',
      channelDescription: 'Notifications for medicine dose reminders',
      importance: Importance.max,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      presentList: true,
      presentBanner: true,
    );

    return const NotificationDetails(android: androidDetails, iOS: iosDetails);
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    await _notifications.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: getNotificationDetails(),
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
    String? payload,
  }) async {
    await _notifications.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: getNotificationDetails(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: payload,
    );
  }

  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id: id);
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }


Future<void> scheduleMedicineNotification({
  required MedicineDoseOccurrence occurrence,
  required String title,
  required String body,
}) async {
  final now = tz.TZDateTime.now(tz.local);

  if (!occurrence.scheduledDate.isAfter(now)) {
    await _notifications.show(
      id: occurrence.notificationId,
      title: title,
      body: body,
      notificationDetails: getNotificationDetails(),
      payload: occurrence.medicineId.toString(),
    );

    return;
  }

  await scheduleNotification(
    id: occurrence.notificationId,
    title: title,
    body: body,
    scheduledDate: occurrence.scheduledDate,
    payload: occurrence.medicineId.toString(),
  );
}


  Future<void> scheduleMedicineNotifications({
    required List<MedicineDoseOccurrence> occurrences,
    required String title,
    required String Function(MedicineDoseOccurrence) bodyBuilder,
  }) async {
    if (occurrences.isEmpty) return;

    for (final occurrence in occurrences) {
      await scheduleMedicineNotification(
        occurrence: occurrence,
        title: title,
        body: bodyBuilder(occurrence),
      );
    }
  }

  Future<void> cancelMedicineNotifications({
    required List<MedicineDoseOccurrence> occurrences,
  }) async {
    for (final occurrence in occurrences) {
      await cancelNotification(occurrence.notificationId);
    }
  }

  Future<void> cancelMedicineNotificationsById({
    required int medicineId,
  }) async {
    final pendingNotifications = await _notifications
        .pendingNotificationRequests();

    for (final notification in pendingNotifications) {
      if (notification.payload == medicineId.toString()) {
        await _notifications.cancel(id: notification.id);
      }
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz_data;

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    
    tz_data.initializeTimeZones();
    try {
      tz.setLocalLocation(tz.getLocation('Asia/Karachi'));
    } catch (_) {
      tz.setLocalLocation(tz.local);
    }

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const initSettings = InitializationSettings(android: androidSettings);

    await _notificationsPlugin.initialize(settings: initSettings);

    await _createNotificationChannel();
    await requestPermissions();
  }

  Future<void> _createNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      'medicine_channel_id_v2', 
      'Medicine Reminders',
      description: 'Reminders to take medicine on time',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
      sound: RawResourceAndroidNotificationSound('alarm'),
      audioAttributesUsage: AudioAttributesUsage.alarm,
    );

    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> requestPermissions() async {
    final androidImpl = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final notifGranted = await androidImpl?.requestNotificationsPermission();
    final exactGranted = await androidImpl?.requestExactAlarmsPermission();

    debugPrint("📱 Notification permission granted: $notifGranted");
    debugPrint("⏰ Exact alarm permission granted: $exactGranted");
  }

  
  Future<bool> canScheduleExact() async {
    final androidImpl = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final result = await androidImpl?.canScheduleExactNotifications();
    debugPrint("🔍 canScheduleExactNotifications: $result");
    return result ?? false;
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    final tzTime = tz.TZDateTime.from(scheduledTime, tz.local);
    final now = tz.TZDateTime.now(tz.local);

    debugPrint("⏰ Scheduling notification id=$id");
    debugPrint("   Now      : $now");
    debugPrint("   Scheduled: $tzTime");

    
    
    final exactAllowed = await canScheduleExact();
    final scheduleMode = exactAllowed
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;

    debugPrint("   Mode: $scheduleMode");

    try {
      await _notificationsPlugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: tzTime,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'medicine_channel_id_v2',
            'Medicine Reminders',
            channelDescription: 'Reminders to take medicine on time',
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
            enableVibration: true,
            fullScreenIntent: true,
            audioAttributesUsage: AudioAttributesUsage.alarm,
            sound: RawResourceAndroidNotificationSound('alarm'),
          ),
        ),
        androidScheduleMode: scheduleMode,
        matchDateTimeComponents: DateTimeComponents.time, 
      );
      debugPrint("✅ Notification scheduled successfully for id=$id");
    } catch (e) {
      debugPrint("❌ Failed to schedule notification id=$id: $e");
      rethrow;
    }
  }

  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id: id);
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }

  
  Future<void> scheduleTestNotification() async {
    final testTime = DateTime.now().add(const Duration(minutes: 1));
    await scheduleNotification(
      id: 99999,
      title: "Test Notification",
      body: "Agar ye dikhi to scheduling kaam kar rahi hai!",
      scheduledTime: testTime,
    );
  }
}
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/notifications/domain/entities/notification_preferences.dart';
import '../../firebase_options.dart';

/// Must be top-level. FCM messages that carry a `notification` payload are
/// displayed by the OS automatically while the app is in background/terminated.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

class NotificationService {
  NotificationService(this._plugin, this._messaging);

  final FlutterLocalNotificationsPlugin _plugin;
  final FirebaseMessaging _messaging;

  static const idDailySummary = 1;
  static const idBreakfast = 2;
  static const idLunch = 3;
  static const idDinner = 4;
  static const idCalorieGoal = 5;

  static const _channel = AndroidNotificationChannel(
    'nutrivision_default',
    'NutriVision',
    description: 'Meal reminders, daily summary and goal alerts',
    importance: Importance.high,
  );

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'nutrivision_default',
      'NutriVision',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  bool get _localSupported => !kIsWeb;

  /// [onForegroundMessage] is called when an FCM message arrives while the app is open.
  Future<void> init({void Function(RemoteMessage)? onForegroundMessage}) async {
    await _messaging.requestPermission();

    FirebaseMessaging.onMessage.listen((message) {
      final n = message.notification;
      if (n != null) {
        showNow(message.hashCode, n.title ?? '', n.body ?? '');
      }
      onForegroundMessage?.call(message);
    });

    if (!_localSupported) return;

    tz.initializeTimeZones();
    final info = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(info.identifier));

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(_channel);
    await android?.requestNotificationsPermission();
  }

  Future<String?> getToken() => _messaging.getToken();
  Stream<String> get onTokenRefresh => _messaging.onTokenRefresh;

  Future<void> showNow(int id, String title, String body) async {
    if (!_localSupported) return;
    await _plugin.show(id: id,title: title, body: body, notificationDetails: _details);
  }

  /// Re-schedules all daily local notifications from the user's settings.
  Future<void> scheduleAll(NotificationPreferences s) async {
    if (!_localSupported) return;

    for (final id in [idDailySummary, idBreakfast, idLunch, idDinner]) {
      await _plugin.cancel(id: id);
    }

    if (s.dailySummaryEnabled) {
      await _daily(idDailySummary, s.summaryMinutes, 'ملخص التغذية اليومي',
          'اطّلع على ملخص سعراتك وعناصرك الغذائية لهذا اليوم');
    }
    if (s.mealRemindersEnabled) {
      await _daily(idBreakfast, s.breakfastMinutes, 'موعد الإفطار',
          'حان وقت الإفطار، لا تنسَ تسجيل وجبتك');
      await _daily(idLunch, s.lunchMinutes, 'موعد الغداء',
          'حان وقت الغداء، لا تنسَ تسجيل وجبتك');
      await _daily(idDinner, s.dinnerMinutes, 'موعد العشاء',
          'حان وقت العشاء، لا تنسَ تسجيل وجبتك');
    }
  }

  Future<void> _daily(int id, int minutes, String title, String body) {
    return _plugin.zonedSchedule(
      id:id,
      title: title,
      body: body,
      scheduledDate: _nextInstance(minutes),
      notificationDetails: _details,
      // Inexact: no SCHEDULE_EXACT_ALARM permission needed (can drift a few minutes).
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time, // repeat daily
    );
  }

  tz.TZDateTime _nextInstance(int minutes) {
    final now = tz.TZDateTime.now(tz.local);
    var d = tz.TZDateTime(
        tz.local, now.year, now.month, now.day, minutes ~/ 60, minutes % 60);
    if (d.isBefore(now)) d = d.add(const Duration(days: 1));
    return d;
  }
}
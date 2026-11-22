import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/notifications/notification_service.dart';
import '../../../dashboard/domain/usecases/get_daily_nutrition_summary.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_preferences.dart';
import '../../domain/repositories/notifications_repository.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit({
    required NotificationsRepository repository,
    required NotificationService service,
    required GetDailyNutritionSummary getDailySummary,
  })  : _repo = repository,
        _service = service,
        _getSummary = getDailySummary,
        super(const NotificationsState());

  final NotificationsRepository _repo;
  final NotificationService _service;
  final GetDailyNutritionSummary _getSummary;

  String? _userId;
  StreamSubscription<List<AppNotification>>? _sub;
  StreamSubscription<String>? _tokenSub;

  String _dayKey(DateTime d) =>
      '${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';

  Future<void> start(String userId) async {
    _userId = userId;
    emit(state.copyWith(isLoading: true));

    await _sub?.cancel();
    _sub = _repo.watchNotifications(userId).listen(
          (items) => emit(state.copyWith(isLoading: false, items: items)),
          onError: (e) =>
              emit(state.copyWith(isLoading: false, error: e.toString())),
        );

    try {
      final settings = await _repo.getSettings(userId);
      emit(state.copyWith(settings: settings));
      await _service.scheduleAll(settings);

      final token = await _service.getToken();
      if (token != null) await _repo.saveFcmToken(userId, token);
      await _tokenSub?.cancel();
      _tokenSub =
          _service.onTokenRefresh.listen((t) => _repo.saveFcmToken(userId, t));

      await syncDue();
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  /// Call this when the app comes to the foreground. Writes history entries
  /// for reminders whose time has already passed today (idempotent).
  Future<void> syncDue() async {
    final uid = _userId;
    if (uid == null) return;

    final now = DateTime.now();
    final day = _dayKey(now);
    final s = state.settings;
    bool passed(int m) => now.hour * 60 + now.minute >= m;

    if (s.mealRemindersEnabled) {
      final meals = [
        ('breakfast', 'موعد الإفطار', s.breakfastMinutes),
        ('lunch', 'موعد الغداء', s.lunchMinutes),
        ('dinner', 'موعد العشاء', s.dinnerMinutes),
      ];
      for (final (key, title, minutes) in meals) {
        if (passed(minutes)) {
          await _add('meal_${key}_$day', NotificationType.mealReminder, title,
              'حان وقت الوجبة، لا تنسَ تسجيلها', _at(now, minutes));
        }
      }
    }

    if (s.dailySummaryEnabled && passed(s.summaryMinutes)) {
      try {
        final r = await _getSummary(userId: uid, date: now);
        await _add(
          'summary_$day',
          NotificationType.dailySummary,
          'ملخص التغذية اليومي',
          'السعرات: ${r.consumedCalories.round()} / ${r.calorieTarget.round()} kcal • '
              'بروتين ${r.consumedProteinGrams.round()}g • '
              'كربوهيدرات ${r.consumedCarbohydrateGrams.round()}g • '
              'دهون ${r.consumedFatGrams.round()}g • ${r.mealCount} وجبات',
          _at(now, s.summaryMinutes),
        );
      } catch (_) {/* summary unavailable, retry on next sync */}
    }
  }

  /// Call after a meal is added successfully.
  Future<void> onMealLogged() async {
    final uid = _userId;
    if (uid == null || !state.settings.calorieGoalEnabled) return;

    final now = DateTime.now();
    final r = await _getSummary(userId: uid, date: now);
    if (r.calorieTarget <= 0 || r.consumedCalories < r.calorieTarget) return;

    const title = 'أحسنت! وصلت لهدفك 🎯';
    final body =
        'وصلت إلى هدف السعرات اليومي (${r.calorieTarget.round()} kcal)';
    final created = await _add(
        'goal_${_dayKey(now)}', NotificationType.calorieGoal, title, body, now);
    if (created) {
      await _service.showNow(NotificationService.idCalorieGoal, title, body);
    }
  }

  /// Use as `onForegroundMessage` of NotificationService.init.
  Future<void> saveFcmMessage(RemoteMessage m) async {
    final uid = _userId;
    final n = m.notification;
    if (uid == null || n == null) return;
    await _add(m.data['notificationId'] ?? m.messageId ?? '${DateTime.now().microsecondsSinceEpoch}',
        NotificationType.general, n.title ?? '', n.body ?? '', DateTime.now());
  }

  DateTime _at(DateTime d, int minutes) =>
      DateTime(d.year, d.month, d.day, minutes ~/ 60, minutes % 60);

  Future<bool> _add(String id, NotificationType type, String title,
      String body, DateTime at) {
    return _repo.addIfAbsent(AppNotification(
      id: id,
      userId: _userId!,
      type: type,
      title: title,
      body: body,
      createdAt: at,
    ));
  }

  Future<void> updateSettings(NotificationPreferences s) async {
    final uid = _userId;
    if (uid == null) return;
    emit(state.copyWith(settings: s));
    await _repo.saveSettings(uid, s);
    await _service.scheduleAll(s);
  }

  Future<void> markAsRead(String id) async {
    if (_userId != null) await _repo.markAsRead(_userId!, id);
  }

  Future<void> markAllAsRead() async {
    if (_userId != null) await _repo.markAllAsRead(_userId!);
  }

  Future<void> delete(String id) async {
    if (_userId != null) await _repo.delete(_userId!, id);
  }

  Future<void> clearAll() async {
    if (_userId != null) await _repo.clearAll(_userId!);
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    _tokenSub?.cancel();
    return super.close();
  }
}
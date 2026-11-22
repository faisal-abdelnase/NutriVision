import '../entities/app_notification.dart';
import '../entities/notification_preferences.dart';

abstract class NotificationsRepository {
  Stream<List<AppNotification>> watchNotifications(String userId);

  /// Returns true if created, false if a notification with this id already exists.
  Future<bool> addIfAbsent(AppNotification notification);

  Future<void> markAsRead(String userId, String id);
  Future<void> markAllAsRead(String userId);
  Future<void> delete(String userId, String id);
  Future<void> clearAll(String userId);

  Future<NotificationPreferences> getSettings(String userId);
  Future<void> saveSettings(String userId, NotificationPreferences settings);
  Future<void> saveFcmToken(String userId, String token);
}
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_preferences.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_data_source.dart';
import '../models/app_notification_model.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource remote;
  NotificationsRepositoryImpl({required this.remote});

  @override
  Stream<List<AppNotification>> watchNotifications(String userId) =>
      remote.watch(userId);

  @override
  Future<bool> addIfAbsent(AppNotification n) =>
      remote.addIfAbsent(AppNotificationModel.fromEntity(n));

  @override
  Future<void> markAsRead(String userId, String id) =>
      remote.markAsRead(userId, id);

  @override
  Future<void> markAllAsRead(String userId) => remote.markAllAsRead(userId);

  @override
  Future<void> delete(String userId, String id) => remote.delete(userId, id);

  @override
  Future<void> clearAll(String userId) => remote.clearAll(userId);

  @override
  Future<NotificationPreferences> getSettings(String userId) =>
      remote.getSettings(userId);

  @override
  Future<void> saveSettings(String userId, NotificationPreferences s) =>
      remote.saveSettings(userId, s);

  @override
  Future<void> saveFcmToken(String userId, String token) =>
      remote.saveFcmToken(userId, token);
}
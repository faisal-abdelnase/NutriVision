import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_preferences.dart';

class NotificationsState {
  final bool isLoading;
  final List<AppNotification> items;
  final NotificationPreferences settings;
  final String? error;

  const NotificationsState({
    this.isLoading = true,
    this.items = const [],
    this.settings = const NotificationPreferences(),
    this.error,
  });

  int get unreadCount => items.where((n) => !n.isRead).length;

  NotificationsState copyWith({
    bool? isLoading,
    List<AppNotification>? items,
    NotificationPreferences? settings,
    String? error,
  }) =>
      NotificationsState(
        isLoading: isLoading ?? this.isLoading,
        items: items ?? this.items,
        settings: settings ?? this.settings,
        error: error,
      );
}
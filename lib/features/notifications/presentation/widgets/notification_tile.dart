import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/app_notification.dart';
import '../cubit/notifications_cubit.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.item});
  final AppNotification item;

  (IconData, Color) _style(BuildContext context) {
    final status = context.statusColors;
    final nutrition = context.nutritionColors;
    return switch (item.type) {
      NotificationType.dailySummary => (Icons.insights, nutrition.calories),
      NotificationType.calorieGoal => (Icons.emoji_events, status.success),
      NotificationType.mealReminder => (Icons.restaurant, status.warning),
      NotificationType.general => (Icons.notifications, status.info),
    };
  }

  @override
  Widget build(BuildContext context) {
    final s = context.surfaceColors;
    final (icon, color) = _style(context);

    return Dismissible(
      key: ValueKey(item.id),
      onDismissed: (_) => context.read<NotificationsCubit>().delete(item.id),
      background: Container(
        decoration: BoxDecoration(
          color: context.statusColors.criticalContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: AlignmentDirectional.centerStart,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Icon(Icons.delete_outline,
            color: context.statusColors.onCriticalContainer),
      ),
      child: Material(
        color: item.isRead ? s.level1 : s.level2,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.read<NotificationsCubit>().markAsRead(item.id),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: s.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.15),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title,
                          style: Theme.of(context).textTheme.titleSmall),
                      const SizedBox(height: 2),
                      Text(item.body,
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 6),
                      Text(Formatters.dateTime(item.createdAt),
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                if (!item.isRead)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(top: 6),
                    decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
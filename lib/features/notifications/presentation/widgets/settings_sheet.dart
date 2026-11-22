import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/notification_preferences.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  String _fmt(BuildContext c, int m) =>
      TimeOfDay(hour: m ~/ 60, minute: m % 60).format(c);

  Future<int?> _pick(BuildContext c, int m) async {
    final t = await showTimePicker(
      context: c,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    return t == null ? null : t.hour * 60 + t.minute;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();

    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final s = state.settings;

        Widget timeTile(String label, int minutes,
            NotificationPreferences Function(int) apply) {
          return ListTile(
            dense: true,
            title: Text(label),
            trailing: Text(_fmt(context, minutes)),
            onTap: () async {
              final m = await _pick(context, minutes);
              if (m != null) cubit.updateSettings(apply(m));
            },
          );
        }

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text('ملخص التغذية اليومي'),
                  value: s.dailySummaryEnabled,
                  onChanged: (v) =>
                      cubit.updateSettings(s.copyWith(dailySummaryEnabled: v)),
                ),
                if (s.dailySummaryEnabled)
                  timeTile('وقت الملخص', s.summaryMinutes,
                      (m) => s.copyWith(summaryMinutes: m)),
                SwitchListTile(
                  title: const Text('عند الوصول لهدف السعرات'),
                  value: s.calorieGoalEnabled,
                  onChanged: (v) =>
                      cubit.updateSettings(s.copyWith(calorieGoalEnabled: v)),
                ),
                SwitchListTile(
                  title: const Text('تذكير مواعيد الوجبات'),
                  value: s.mealRemindersEnabled,
                  onChanged: (v) =>
                      cubit.updateSettings(s.copyWith(mealRemindersEnabled: v)),
                ),
                if (s.mealRemindersEnabled) ...[
                  timeTile('الإفطار', s.breakfastMinutes,
                      (m) => s.copyWith(breakfastMinutes: m)),
                  timeTile('الغداء', s.lunchMinutes,
                      (m) => s.copyWith(lunchMinutes: m)),
                  timeTile('العشاء', s.dinnerMinutes,
                      (m) => s.copyWith(dinnerMinutes: m)),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
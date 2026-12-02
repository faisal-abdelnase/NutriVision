import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_vision/core/di/notifications_injection.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';
import '../widgets/notification_tile.dart';
import '../widgets/settings_sheet.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<NotificationsCubit>()
        ..start(FirebaseAuth.instance.currentUser!.uid),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('الإشعارات'),
            actions: [
              IconButton(
                tooltip: 'تحديد الكل كمقروء',
                icon: const Icon(Icons.done_all),
                onPressed: () =>
                    context.read<NotificationsCubit>().markAllAsRead(),
              ),
              IconButton(
                tooltip: 'مسح الكل',
                icon: const Icon(Icons.delete_sweep_outlined),
                onPressed: () => _confirmClear(context),
              ),
              IconButton(
                tooltip: 'الإعدادات',
                icon: const Icon(Icons.tune),
                onPressed: () => _openSettings(context),
              ),
            ],
          ),
          body: BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.error != null && state.items.isEmpty) {
                return Center(child: Text(state.error!));
              }
              if (state.items.isEmpty) {
                return const Center(child: Text('لا توجد إشعارات بعد'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) =>
                    NotificationTile(item: state.items[i]),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final cubit = context.read<NotificationsCubit>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('مسح كل الإشعارات؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('مسح'),
          ),
        ],
      ),
    );
    if (ok == true) cubit.clearAll();
  }

  void _openSettings(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const SettingsSheet()),
    );
  }
}

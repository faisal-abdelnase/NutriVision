import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';

import '../../features/dashboard/domain/usecases/get_daily_nutrition_summary.dart';
import '../../features/notifications/data/datasources/notifications_remote_data_source.dart';
import '../../features/notifications/data/repositories/notifications_repository_impl.dart';
import '../../features/notifications/domain/repositories/notifications_repository.dart';
import '../../features/notifications/presentation/cubit/notifications_cubit.dart';
import '../notifications/notification_service.dart';

final sl = GetIt.instance;

/// Call AFTER registerDashboardDependencies().
void registerNotificationsDependencies() {
  sl.registerLazySingleton(() => NotificationService(
        FlutterLocalNotificationsPlugin(),
        FirebaseMessaging.instance,
      ));

  sl.registerLazySingleton(
    () => NotificationsRemoteDataSource(firestore: sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryImpl(remote: sl<NotificationsRemoteDataSource>()),
  );

  // Singleton: one shared instance for the app, the badge, and the screen.
  sl.registerLazySingleton(() => NotificationsCubit(
        repository: sl<NotificationsRepository>(),
        service: sl<NotificationService>(),
        getDailySummary: sl<GetDailyNutritionSummary>(),
      ));
}
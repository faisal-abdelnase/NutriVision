import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_vision/features/meal_analysis/presentation/cubit/meal_analysis_cubit.dart';
import 'package:nutri_vision/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/auth_dependencies.dart';
import 'core/di/dashboard_injection.dart';
import 'core/localization/locale_cubit.dart';
import 'core/localization/localization_config.dart';
import 'core/routing/app_router.dart';
import 'core/routing/route_names.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/authentication/presentation/cubit/auth_cubit.dart';
import 'features/meal_tracking/presentation/cubit/meal_cubit.dart';
import 'features/notifications/presentation/cubit/notifications_cubit.dart';
import 'features/nutrition_profile/presentation/cubit/nutrition_profile_cubit.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';

class NutriVision extends StatefulWidget {
  const NutriVision({super.key, required this.preferences});

  final SharedPreferences preferences;

  @override
  State<NutriVision> createState() => _NutriVisionState();
}

class _NutriVisionState extends State<NutriVision>  with WidgetsBindingObserver {


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      sl<NotificationsCubit>().syncDue();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit(widget.preferences)),
        BlocProvider(create: (_) => LocaleCubit(widget.preferences)),
        BlocProvider(
          create: (_) {
            final authDependencies = AuthDependencies();
            return AuthCubit(
              signInUseCase: authDependencies.signIn,
              signUpUseCase: authDependencies.signUp,
              signOutUseCase: authDependencies.signOut,
              sendPasswordResetEmailUseCase:
                  authDependencies.sendPasswordResetEmail,
              signInWithGoogleUseCase: authDependencies.signInWithGoogle,
            );
          },
        ),

        // BlocProvider.value(
        //   value: sl<NotificationsCubit>()
        //     ..start(FirebaseAuth.instance.currentUser!.uid),
        // ),

        

        BlocProvider<OnboardingCubit>(
          lazy: false,
          create: (_) => sl<OnboardingCubit>(),
        ),

        // ProfileCubit is only created when a user is already authenticated.
        // During onboarding there is no signed-in user, so we guard the UID
        // lookup behind a null check and defer initialisation to the auth flow.
        BlocProvider(
          create: (_) {
            final uid = FirebaseAuth.instance.currentUser?.uid;
            final cubit = sl<ProfileCubit>();
            if (uid != null) {
              cubit.loadProfile(uid);
            }
            return cubit;
          },
        ),

        BlocProvider<MealAnalysisCubit>(
          create: (_) => sl<MealAnalysisCubit>(),
        ),
        BlocProvider<MealCubit>(
          create: (_) => sl<MealCubit>(),
        ),
        BlocProvider(
          create: (_) {
            final uid = FirebaseAuth.instance.currentUser?.uid;
            return sl<NutritionProfileCubit>()..loadInitialProfile(userId: uid);
          },
        ),
      ],
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) => BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(locale),
            darkTheme: AppTheme.dark(locale),
            themeMode: themeMode,
            locale: locale,
            supportedLocales: LocalizationConfig.supportedLocales,
            localizationsDelegates: LocalizationConfig.delegates,
            localeResolutionCallback: LocalizationConfig.resolveLocale,
            initialRoute: RouteNames.root,
            onGenerateRoute: (settings) => AppRouter.generateRoute(settings),
          ),
        ),
      ),
    );
  }
}

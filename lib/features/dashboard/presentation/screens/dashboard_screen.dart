


import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dashboard_injection.dart';
import '../cubit/dashboard_cubit.dart';
import '../widgets/dashboard_view.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    this.userId,
  });

  final String? userId;

  @override
  Widget build(BuildContext context) {
    final uid = userId ?? FirebaseAuth.instance.currentUser?.uid;

    if (uid == null || uid.trim().isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text('Sign in to view your dashboard.'),
        ),
      );
    }

    return BlocProvider(
      create: (_) => sl<DashboardCubit>()
        ..loadDashboard(userId: uid),
      child: DashboardView(userId: uid),
    );
  }
}

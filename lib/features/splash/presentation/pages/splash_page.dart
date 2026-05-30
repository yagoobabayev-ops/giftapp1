import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/local/app_preferences.dart';
import '../../../../core/routing/app_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_navigate);
  }

  Future<void> _navigate() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) {
      return;
    }

    final route = sl<AppPreferences>().hasSeenOnboarding
        ? AppRoutes.home
        : AppRoutes.onboarding;

    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('GiftApp'),
      ),
    );
  }
}

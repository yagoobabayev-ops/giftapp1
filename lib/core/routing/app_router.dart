import 'package:flutter/material.dart';

import '../../features/gifts/presentation/pages/gift_form_page.dart';
import '../../features/gifts/presentation/pages/gift_ideas_page.dart';
import '../../features/gifts/presentation/pages/results_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/paywall/presentation/pages/paywall_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRoutes {
  const AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const giftForm = '/gift-form';
  static const results = '/results';
  static const paywall = '/paywall';
}

class AppRouter {
  const AppRouter._();

  static Map<String, WidgetBuilder> get routes => {
        AppRoutes.splash: (_) => const SplashPage(),
        AppRoutes.onboarding: (_) => const OnboardingPage(),
        AppRoutes.home: (_) => const GiftIdeasPage(),
        AppRoutes.giftForm: (_) => const GiftFormPage(),
        AppRoutes.results: (_) => const ResultsPage(),
        AppRoutes.paywall: (_) => const PaywallPage(),
      };
}

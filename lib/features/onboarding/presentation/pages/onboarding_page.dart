import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/local/app_preferences.dart';
import '../../../../core/routing/app_router.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                'Gift ideas in seconds',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Tell GiftApp who you are shopping for, the occasion, and your budget.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    await sl<AppPreferences>().setOnboardingSeen();
                    if (context.mounted) {
                      Navigator.of(context).pushReplacementNamed(
                        AppRoutes.home,
                      );
                    }
                  },
                  child: const Text('Get started'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/routing/app_router.dart';
import '../providers/gift_providers.dart';

class ResultsPage extends ConsumerWidget {
  const ResultsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(giftGenerationProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Results')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          results.when(
            data: (items) {
              if (items.isEmpty) {
                return const Text('No results yet.');
              }

              return Column(
                children: [
                  for (final idea in items)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(idea.title),
                      subtitle: Text(idea.reason),
                    ),
                ],
              );
            },
            error: (error, stackTrace) => Text(error.toString()),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.home,
              (route) => false,
            ),
            child: const Text('Back to home'),
          ),
        ],
      ),
    );
  }
}

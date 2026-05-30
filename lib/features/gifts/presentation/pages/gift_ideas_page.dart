import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/routing/app_router.dart';
import '../providers/gift_providers.dart';

class GiftIdeasPage extends ConsumerWidget {
  const GiftIdeasPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(giftHistoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('GiftApp')),
      body: RefreshIndicator(
        onRefresh: () => ref.read(giftHistoryProvider.notifier).refresh(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Find a thoughtful gift',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Generate gift ideas and keep your recent results on this device.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(context).pushNamed(
                AppRoutes.giftForm,
              ),
              child: const Text('Start gift form'),
            ),
            const SizedBox(height: 24),
            Text(
              'History',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            history.when(
              data: (items) {
                if (items.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text('No saved results yet.'),
                  );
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
          ],
        ),
      ),
    );
  }
}

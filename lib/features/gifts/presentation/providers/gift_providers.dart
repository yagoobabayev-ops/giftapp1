import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/gift_idea.dart';
import '../../domain/usecases/generate_gift_ideas.dart';
import '../../domain/usecases/get_gift_history.dart';

final giftHistoryProvider =
    AsyncNotifierProvider<GiftHistoryNotifier, List<GiftIdea>>(
  GiftHistoryNotifier.new,
);

final giftGenerationProvider =
    AsyncNotifierProvider<GiftGenerationNotifier, List<GiftIdea>>(
  GiftGenerationNotifier.new,
);

class GiftHistoryNotifier extends AsyncNotifier<List<GiftIdea>> {
  @override
  Future<List<GiftIdea>> build() => sl<GetGiftHistory>()();

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => sl<GetGiftHistory>()());
  }
}

class GiftGenerationNotifier extends AsyncNotifier<List<GiftIdea>> {
  @override
  Future<List<GiftIdea>> build() async => const [];

  Future<void> generate({
    required String recipient,
    required String occasion,
    required String budget,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => sl<GenerateGiftIdeas>()(
        recipient: recipient,
        occasion: occasion,
        budget: budget,
      ),
    );
    ref.invalidate(giftHistoryProvider);
  }
}

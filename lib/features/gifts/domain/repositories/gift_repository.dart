import '../entities/gift_idea.dart';

abstract interface class GiftRepository {
  Future<List<GiftIdea>> getHistory();

  Future<List<GiftIdea>> generateIdeas({
    required String recipient,
    required String occasion,
    required String budget,
  });

  Future<void> saveIdea(GiftIdea idea);
}

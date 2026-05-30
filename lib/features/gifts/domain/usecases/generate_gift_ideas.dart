import '../entities/gift_idea.dart';
import '../repositories/gift_repository.dart';

class GenerateGiftIdeas {
  const GenerateGiftIdeas(this._repository);

  final GiftRepository _repository;

  Future<List<GiftIdea>> call({
    required String recipient,
    required String occasion,
    required String budget,
  }) {
    return _repository.generateIdeas(
      recipient: recipient,
      occasion: occasion,
      budget: budget,
    );
  }
}

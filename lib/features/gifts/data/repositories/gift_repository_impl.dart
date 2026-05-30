import '../../domain/entities/gift_idea.dart';
import '../../domain/repositories/gift_repository.dart';
import '../datasources/gift_local_data_source.dart';
import '../datasources/openai_gift_data_source.dart';
import '../models/gift_idea_model.dart';

class GiftRepositoryImpl implements GiftRepository {
  const GiftRepositoryImpl(this._giftLocalDataSource, this._openAiDataSource);

  final GiftLocalDataSource _giftLocalDataSource;
  final OpenAiGiftDataSource _openAiDataSource;

  @override
  Future<List<GiftIdea>> getHistory() => _giftLocalDataSource.getHistory();

  @override
  Future<List<GiftIdeaModel>> generateIdeas({
    required String recipient,
    required String occasion,
    required String budget,
  }) async {
    final ideas = await _openAiDataSource.generateIdeas(
      recipient: recipient,
      occasion: occasion,
      budget: budget,
    );
    await _giftLocalDataSource.saveIdeas(ideas);
    return ideas;
  }

  @override
  Future<void> saveIdea(GiftIdea idea) {
    return _giftLocalDataSource.saveIdea(GiftIdeaModel.fromEntity(idea));
  }
}

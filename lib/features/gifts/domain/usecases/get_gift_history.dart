import '../entities/gift_idea.dart';
import '../repositories/gift_repository.dart';

class GetGiftHistory {
  const GetGiftHistory(this._repository);

  final GiftRepository _repository;

  Future<List<GiftIdea>> call() => _repository.getHistory();
}

import 'package:openai_dart/openai_dart.dart';

import '../../../../core/config/app_config.dart';
import '../models/gift_idea_model.dart';

abstract interface class OpenAiGiftDataSource {
  Future<List<GiftIdeaModel>> generateIdeas({
    required String recipient,
    required String occasion,
    required String budget,
  });
}

class OpenAiGiftDataSourceImpl implements OpenAiGiftDataSource {
  const OpenAiGiftDataSourceImpl(this._client);

  final OpenAIClient _client;

  @override
  Future<List<GiftIdeaModel>> generateIdeas({
    required String recipient,
    required String occasion,
    required String budget,
  }) async {
    final response = await _client.responses.create(
      CreateResponseRequest(
        model: AppConfig.openAiModel,
        input: ResponseInput.text(
          'Suggest 3 concise gift ideas for $recipient. '
          'Occasion: $occasion. Budget: $budget. '
          'Return each idea as "Title - Reason".',
        ),
      ),
    );

    final lines = response.outputText
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .take(3)
        .toList();

    return [
      for (final (index, line) in lines.indexed)
        GiftIdeaModel(
          id: DateTime.now().microsecondsSinceEpoch.toString() + '-$index',
          title: line.split(' - ').first,
          reason: line.contains(' - ') ? line.split(' - ').last : line,
          createdAt: DateTime.now(),
        ),
    ];
  }
}

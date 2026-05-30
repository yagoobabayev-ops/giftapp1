import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/gift_idea_model.dart';

abstract interface class GiftLocalDataSource {
  Future<List<GiftIdeaModel>> getHistory();

  Future<void> saveIdea(GiftIdeaModel idea);

  Future<void> saveIdeas(List<GiftIdeaModel> ideas);
}

class SharedPreferencesGiftLocalDataSource implements GiftLocalDataSource {
  const SharedPreferencesGiftLocalDataSource(this._preferences);

  static const _historyKey = 'gift_history';

  final SharedPreferences _preferences;

  @override
  Future<List<GiftIdeaModel>> getHistory() async {
    final rawItems = _preferences.getStringList(_historyKey) ?? const [];

    return rawItems
        .map(
          (raw) => GiftIdeaModel.fromLocalJson(
            Map<String, dynamic>.from(jsonDecode(raw) as Map),
          ),
        )
        .toList();
  }

  @override
  Future<void> saveIdea(GiftIdeaModel idea) => saveIdeas([idea]);

  @override
  Future<void> saveIdeas(List<GiftIdeaModel> ideas) async {
    final history = await getHistory();
    final updated = [...ideas, ...history].take(50).toList();
    final rawItems = updated
        .map((idea) => jsonEncode(idea.toLocalJson()))
        .toList(growable: false);

    await _preferences.setStringList(_historyKey, rawItems);
  }
}

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:collecting_chat_english_words_app/data/words.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CollectedWordsNotifier extends Notifier<Map<String, int>> {
  static const _storageKey = 'collected_words';

  @override
  Map<String, int> build() {
    _loadFromStorage();
    return {};
  }

  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);

    if (jsonString != null) {
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      // Convert dynamic values to int
      state = decoded.map((key, value) => MapEntry(key, value as int));
    }
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(state);
    await prefs.setString(_storageKey, jsonString);
  }

  void addWords(List<String> words) {
    final newState = Map<String, int>.from(state);

    for (var word in words) {
      if (word.length > 3 && englishWords.contains(word)) {
        newState[word] = (newState[word] ?? 0) + 1;
      }
    }

    state = newState;
    _saveToStorage(); // ✅ Save after update
  }

  Future<void> clear() async {
    state = {};
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}

final collectedWordsProvider =
    NotifierProvider<CollectedWordsNotifier, Map<String, int>>(
      () => CollectedWordsNotifier(),
    );

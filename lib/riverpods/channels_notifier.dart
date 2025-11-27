import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChannelsNotifier extends StateNotifier<List<String>> {
  ChannelsNotifier() : super([]) {
    _loadChannels(); // Load data on startup
  }

  static const _key = 'saved_channels';

  Future<void> _loadChannels() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key) ?? [];
    state = saved;
  }

  Future<void> _saveChannels() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, state);
  }

  void add(String channel) {
    final name = channel.trim().toLowerCase();
    if (!state.contains(name)) {
      state = [...state, name];
      _saveChannels();
    }
  }

  void addMultiple(List<String> newChannels) {
    final filtered = newChannels
        .map((c) => c.trim().toLowerCase())
        .where((c) => !state.contains(c))
        .toList();

    if (filtered.isNotEmpty) {
      state = [...state, ...filtered];
      _saveChannels();
    }
  }

  Future<void> clear() async {
    state = [];
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_key);
  }
}

final channelsProvider = StateNotifierProvider<ChannelsNotifier, List<String>>(
  (ref) => ChannelsNotifier(),
);

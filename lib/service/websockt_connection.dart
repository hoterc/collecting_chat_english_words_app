import 'package:collecting_chat_english_words_app/riverpods/channels_notifier.dart';
import 'package:collecting_chat_english_words_app/riverpods/collected_words_notifier.dart';
import 'package:collecting_chat_english_words_app/riverpods/english_words_notifier.dart';
import 'package:collecting_chat_english_words_app/service/twitch_configuration.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class TwitchChat {
  final WidgetRef ref;

  late WebSocketChannel _channel;
  bool _isConnected = false;
  bool _shouldReconnect = true;

  TwitchChat({required this.ref});

  void connect() {
    if (_isConnected) return;

    _shouldReconnect = true;
    _channel = IOWebSocketChannel.connect('wss://irc-ws.chat.twitch.tv:443');

    _channel.sink.add('PASS oauth:$oauthToken');
    _channel.sink.add('NICK $twitchUsername');

    // Join all channels currently in the provider
    for (final channel in ref.read(channelsProvider)) {
      _channel.sink.add('JOIN #$channel');
    }

    _isConnected = true;

    _channel.stream.listen(
      _handleIncomingMessage,
      onDone: () {
        _isConnected = false;
        if (_shouldReconnect) {
          Future.delayed(const Duration(seconds: 5), () => connect());
        }
      },
      onError: (error) {
        _isConnected = false;
        if (_shouldReconnect) {
          Future.delayed(const Duration(seconds: 5), () => connect());
        }
      },
    );
  }

  void addChannel(String channel) {
    // Add to provider
    ref.read(channelsProvider.notifier).add(channel);

    // Join immediately if connected
    if (_isConnected) {
      _channel.sink.add('JOIN #${channel.toLowerCase()}');
    }
  }

  /// Handle incoming messages from Twitch
  void _handleIncomingMessage(dynamic message) {
    if (message is! String) return;

    if (message.startsWith('PING')) {
      _channel.sink.add('PONG :tmi.twitch.tv');
      return;
    }

    final parts = message.split(' ');

    // Only process chat messages
    if (parts.length > 3 && parts[1] == 'PRIVMSG') {
      final content = parts.sublist(3).join(' ').substring(1);

      final words = content
          .split(RegExp(r'[\s\r\n]+'))
          .map((w) => w.trim())
          .where((w) => w.isNotEmpty)
          .where((w) => !w.startsWith('@'))
          .map((w) => w.replaceAll(RegExp(r'^[^\w]+|[^\w]+$'), ''))
          .where((w) => w.isNotEmpty)
          .toList();

      // Update your word maps
      ref.read(allEnglishWordsProvider.notifier).addWords(words);
      ref.read(collectedWordsProvider.notifier).addWords(words);
    }
  }

  /// Close the connection
  void close() {
    _shouldReconnect = false;
    if (_isConnected) {
      _channel.sink.close();
      _isConnected = false;
    }
  }

  bool get isConnected => _isConnected;
}

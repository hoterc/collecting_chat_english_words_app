/// HomePage
/// Main UI screen for controlling the Twitch connection,
/// managing channels, and displaying collected words.
library;

import 'package:collecting_chat_english_words_app/dialogs/add_channel_dialog.dart';
import 'package:collecting_chat_english_words_app/riverpods/riverpods.dart';
import 'package:collecting_chat_english_words_app/service/websockt_connection.dart';
import 'package:collecting_chat_english_words_app/widgets/channel_list_widget.dart';
import 'package:collecting_chat_english_words_app/widgets/words_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  /// Handles Twitch WebSocket connection + channel management
  late TwitchChat twitchChat;

  @override
  void initState() {
    super.initState();
    // Initialize the TwitchChat service with Riverpod ref
    twitchChat = TwitchChat(ref: ref);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Collecting English Words from Twitch chat'),
      ),
      body: Padding(
        padding: EdgeInsets.all(2.h),
        child: Column(
          children: [
            /// ===== Top Button Controls =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// Start / Stop Twitch Collection
                ElevatedButton.icon(
                  onPressed: () {
                    if (twitchChat.isConnected) {
                      twitchChat.close();
                    } else {
                      twitchChat.connect();
                    }
                    setState(() {});
                  },
                  icon: Icon(
                    twitchChat.isConnected ? Icons.stop : Icons.play_arrow,
                    color: Colors.white,
                  ),
                  label: Text(
                    twitchChat.isConnected
                        ? 'Stop Collecting'
                        : 'Start Collecting',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                      vertical: 2.h,
                    ),
                    backgroundColor: twitchChat.isConnected
                        ? Colors.redAccent
                        : Colors.green,
                  ),
                ),

                SizedBox(width: 2.w),

                /// Add Channels Button
                ElevatedButton.icon(
                  onPressed: () {
                    showAddChannelDialog(
                      context: context,
                      onChannelAdded: (channel) {
                        twitchChat.addChannel(channel);
                      },
                    );
                  },
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text('Add Channels'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 1.8.h,
                    ),
                    backgroundColor: Colors.blueAccent,
                  ),
                ),

                SizedBox(width: 2.w),

                /// Copy collected words to clipboard
                ElevatedButton.icon(
                  onPressed: () {
                    final collectedWords = ref.read(collectedWordsProvider);

                    if (collectedWords.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No collected words to copy'),
                        ),
                      );
                      return;
                    }

                    // Convert map to Dart map format
                    final buffer = StringBuffer()..writeln('{');
                    collectedWords.forEach((key, value) {
                      buffer.writeln('  "$key": $value,');
                    });
                    buffer.writeln('}');

                    Clipboard.setData(ClipboardData(text: buffer.toString()));

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copied as Dart Map ✅')),
                    );
                  },
                  icon: const Icon(Icons.copy_all, color: Colors.white),
                  label: const Text('Copy Words'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                ),
              ],
            ),

            SizedBox(height: 2.h),

            /// ===== Channels List =====
            ChannelListWidget(
              channels: ref.watch(channelsProvider),
              onClearChannels: () {
                ref.read(channelsProvider.notifier).clear();
              },
            ),

            SizedBox(height: 2.h),

            /// ===== Word Lists Side by Side =====
            Expanded(
              child: Row(
                children: [
                  WordListWidget(
                    words: ref.watch(allEnglishWordsProvider),
                    title: "All Words",
                    isCollectedList: false,
                  ),
                  SizedBox(width: 2.w),
                  Icon(Icons.arrow_forward, size: 8.w),
                  SizedBox(width: 2.w),
                  WordListWidget(
                    words: ref.watch(collectedWordsProvider),
                    title: "Collected Words",
                    isCollectedList: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

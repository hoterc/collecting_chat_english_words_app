import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:collecting_chat_english_words_app/dialogs/confirm_dialog.dart';

class ChannelListWidget extends ConsumerWidget {
  /// List of channel names
  final List<String> channels;

  /// Callback when user confirms clearing channels
  final VoidCallback onClearChannels;

  const ChannelListWidget({
    super.key,
    required this.channels,
    required this.onClearChannels,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channelCount = channels.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Title + Clear Button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Channels ($channelCount)",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () async {
                final confirm = await showConfirmDialog(
                  context: context,
                  title: "Clear channels?",
                  message: "This will remove all saved channels.",
                );

                if (confirm) {
                  onClearChannels();
                }
              },
              icon: const Icon(
                Icons.delete_forever,
                color: Colors.red,
                size: 30,
              ),
            ),
          ],
        ),

        SizedBox(height: 0.5.h),

        /// Horizontal List of channels
        SizedBox(
          height: 7.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: channelCount,
            itemBuilder: (context, index) {
              final channel = channels[index];

              return Container(
                margin: EdgeInsets.symmetric(horizontal: 0.5.w),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: const Color.fromARGB(255, 23, 50, 71),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: Text(
                        channel,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

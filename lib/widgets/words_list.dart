import 'package:collecting_chat_english_words_app/riverpods/english_words_notifier.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:collecting_chat_english_words_app/dialogs/confirm_dialog.dart';
import 'package:collecting_chat_english_words_app/riverpods/collected_words_notifier.dart';

/// A reusable widget that displays a list of words and their frequencies.
/// Works for both:
/// All Words
/// Collected Words
class WordListWidget extends ConsumerWidget {
  final Map<String, int> words;
  final String title;
  final bool isCollectedList;

  const WordListWidget({
    super.key,
    required this.words,
    required this.title,
    required this.isCollectedList,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Convert map to list and sort by count (descending)
    final sortedEntries = words.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(31, 3, 21, 102),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: EdgeInsets.all(1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ✅ Title + Clear button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$title (${words.length})",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13.sp,
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    // Confirm delete dialog
                    final confirm = await showConfirmDialog(
                      context: context,
                      title: "Clear words?",
                      message: "This will delete all saved words.",
                    );

                    if (!confirm) return;

                    // Clear from the correct provider
                    if (isCollectedList) {
                      ref.read(collectedWordsProvider.notifier).clear();
                    } else {
                      ref.read(allEnglishWordsProvider.notifier).clear();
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

            SizedBox(height: 1.h),

            /// ✅ Word list content
            Expanded(
              child: sortedEntries.isEmpty
                  ? const Center(child: Text('No words found.'))
                  : ListView.builder(
                      itemCount: sortedEntries.length,
                      itemBuilder: (context, index) {
                        final entry = sortedEntries[index];

                        return ListTile(
                          title: Text(entry.key),
                          trailing: Text(
                            entry.value.toString(),
                            style: TextStyle(fontSize: 15.sp),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

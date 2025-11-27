import 'package:flutter/material.dart';

/// Shows a dialog that allows the user to enter one or more channels.
/// Returns a Future so it can be awaited if needed.
Future<void> showAddChannelDialog({
  required BuildContext context,
  required void Function(String channel) onChannelAdded,
}) async {
  final controller = TextEditingController();

  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          "You can add more than one channel if there is a space between names",
        ),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Enter channel name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final input = controller.text.trim();

              // Handle multiple channels separated by spaces
              if (input.isNotEmpty) {
                final channels = input.split(' ');

                for (var c in channels) {
                  final normalized = c.trim().toLowerCase();
                  if (normalized.isNotEmpty) {
                    onChannelAdded(normalized);
                  }
                }
              }

              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      );
    },
  );
}

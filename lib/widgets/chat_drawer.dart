import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/chat.dart';
import '../providers/chat_provider.dart';

class ChatDrawer extends StatelessWidget {
  const ChatDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Consumer<ChatProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        provider.createNewChat();
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text("New Chat"),
                    ),
                  ),
                ),

                const Divider(height: 1),

                Expanded(
                  child: provider.chats.isEmpty
                      ? const Center(
                          child: Text(
                            "No conversations yet",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: provider.chats.length,
                          itemBuilder: (context, index) {
                            final chat = provider.chats[index];
                            final isSelected =
                                provider.currentChat?.id == chat.id;

                            return _ChatTile(
                              chat: chat,
                              isSelected: isSelected,
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final Chat chat;
  final bool isSelected;

  const _ChatTile({
    required this.chat,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ChatProvider>();

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isSelected
            ? Theme.of(context).colorScheme.primary.withOpacity(0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: const Icon(Icons.chat_bubble_outline),
        title: Text(
          chat.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        selected: isSelected,

        onTap: () {
          provider.selectChat(chat);
          Navigator.pop(context);
        },

        onLongPress: () {
          _showRenameDialog(context, provider);
        },

        trailing: IconButton(
          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
          ),
          onPressed: () {
            _showDeleteDialog(context, provider);
          },
        ),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    ChatProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Chat"),
        content: const Text(
          "Are you sure you want to delete this conversation?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          FilledButton(
            onPressed: () {
              provider.deleteChat(chat.id);
              Navigator.pop(context);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  void _showRenameDialog(
    BuildContext context,
    ChatProvider provider,
  ) {
    final controller = TextEditingController(text: chat.title);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Rename Chat"),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Chat title",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          FilledButton(
            onPressed: () {
              final title = controller.text.trim();

              if (title.isNotEmpty) {
                provider.renameChat(chat, title);
              }

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  static String _formatDate(DateTime date) {
    final now = DateTime.now();

    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return "Today";
    }

    final yesterday = now.subtract(const Duration(days: 1));

    if (date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day) {
      return "Yesterday";
    }

    return "${date.day}/${date.month}/${date.year}";
  }
}
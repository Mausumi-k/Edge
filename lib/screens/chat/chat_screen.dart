import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/chat_provider.dart';
import '../../widgets/chat_bubble.dart';
import '../../widgets/typing_indicator.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;

  const ChatScreen({
    super.key,
    required this.chatId,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<ChatProvider>(context, listen: false);

      provider.openChat(widget.chatId);

      _scrollToBottom();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _sendMessage(ChatProvider provider) async {
    final text = _controller.text.trim();

    if (text.isEmpty) return;

    _controller.clear();

    await provider.sendMessage(text);

    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ChatProvider>(
      builder: (context, provider, child) {
        final chat = provider.currentChat;

        if (chat == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final messages = chat.messages;

        return Scaffold(
          appBar: AppBar(
            title: Text(chat.title),
            centerTitle: false,
          ),
                    body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    itemCount: messages.length +
                        (provider.isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (provider.isTyping &&
                          index == messages.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: TypingIndicator(),
                        );
                      }

                      final message = messages[index];

                      return ChatBubble(
                        message: message,
                      );
                    },
                  ),
                ),

                const Divider(height: 1),

                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      12,
                      10,
                      12,
                      12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            textCapitalization:
                                TextCapitalization.sentences,
                            minLines: 1,
                            maxLines: 5,
                            onSubmitted: (_) =>
                                _sendMessage(provider),
                            decoration: InputDecoration(
                              hintText: "Ask anything...",
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(28),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding:
                                  const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        AnimatedScale(
                          duration:
                              const Duration(milliseconds: 180),
                          scale: provider.isTyping ? 0.9 : 1,
                          child: FloatingActionButton.small(
                            heroTag: "send_button",
                            onPressed: provider.isTyping
                                ? null
                                : () => _sendMessage(provider),
                            child: const Icon(Icons.send_rounded),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
                  );
      },
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import '../models/chat_message.dart';
import '../services/gemini_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  bool isTyping = false;

  List<ChatMessage> messages = [
    ChatMessage(
      text: "Hello! I'm Edge.",
      isUser: false,
    ),
    ChatMessage(
      text: "Ask me anything.",
      isUser: false,
    ),
  ];

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> sendMessage() async {
    String message = controller.text.trim();

    if (message.isEmpty) return;

    setState(() {
      messages.add(
        ChatMessage(
          text: message,
          isUser: true,
        ),
      );

      isTyping = true;
    });

    controller.clear();
    scrollToBottom();

    String reply = await GeminiService.getResponse(message);

    setState(() {
      messages.add(
        ChatMessage(
          text: reply,
          isUser: false,
        ),
      );

      isTyping = false;
    });

    scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edge AI",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              child: Center(
                child: Text(
                  "Edge AI",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {

                final chat = messages[index];

                return Align(
                  alignment: chat.isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: GestureDetector(
                    onLongPress: () {
                      Clipboard.setData(
                        ClipboardData(text: chat.text),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Copied"),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },

                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        vertical: 6,
                      ),

                      padding: const EdgeInsets.all(14),

                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width * 0.70,
                      ),

                      decoration: BoxDecoration(
                        color: chat.isUser
                            ? Colors.blue
                            : Colors.green.shade100,

                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(20),
                          topRight: const Radius.circular(20),
                          bottomLeft:
                              Radius.circular(chat.isUser ? 20 : 4),
                          bottomRight:
                              Radius.circular(chat.isUser ? 4 : 20),
                        ),
                      ),

                      child: chat.isUser
                          ? Text(
                              chat.text,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            )
                          : Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                const Text(
                                  "🤖 ",
                                  style: TextStyle(
                                    fontSize: 22,
                                  ),
                                ),

                                Expanded(
                                  child: MarkdownBody(
                                    selectable: true,
                                    data: chat.text,

                                    styleSheet:
                                        MarkdownStyleSheet(
                                      p: const TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                      ),

                                      h1: const TextStyle(
                                        fontSize: 28,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),

                                      h2: const TextStyle(
                                        fontSize: 24,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),

                                      h3: const TextStyle(
                                        fontSize: 20,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (isTyping)
            const Padding(
              padding: EdgeInsets.only(
                left: 20,
                bottom: 8,
              ),

              child: Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  "Edge is typing...",
                  style: TextStyle(
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),

          const Divider(height: 1),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),

              child: Row(
                children: [

                  Expanded(
                    child: TextField(
                      controller: controller,

                      textCapitalization:
                          TextCapitalization.sentences,

                      decoration: InputDecoration(
                        hintText:
                            "Ask Edge anything...",

                        filled: true,

                        fillColor:
                            Colors.grey.shade100,

                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),

                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(30),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),

                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),

                  const SizedBox(width: 10),

                  CircleAvatar(
                    radius: 27,
                    backgroundColor:
                        Colors.deepPurple,

                    child: IconButton(
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                      ),

                      onPressed: sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
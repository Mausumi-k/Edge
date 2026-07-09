import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/chat.dart';
import '../models/chat_message.dart';

class ChatProvider extends ChangeNotifier {
  final _uuid = const Uuid();

  final List<Chat> _chats = [];

  Chat? _currentChat;

  List<Chat> get chats => _chats;

  Chat? get currentChat => _currentChat;

  List<ChatMessage> get messages =>
      _currentChat?.messages ?? [];

  ChatProvider() {
    createNewChat();
  }

  void createNewChat() {
    final chat = Chat(
      id: _uuid.v4(),
      title: "New Chat",
      messages: [
        ChatMessage(
          text: "👋 Hello! I'm Edge AI.",
          isUser: false,
        ),
        ChatMessage(
          text:
              "I'm your offline-first AI assistant.\n\nAsk me anything!",
          isUser: false,
        ),
      ],
    );

    _chats.insert(0, chat);

    _currentChat = chat;

    notifyListeners();
  }

  void switchChat(String id) {
    _currentChat = _chats.firstWhere(
      (chat) => chat.id == id,
    );

    notifyListeners();
  }

  void addUserMessage(String text) {
    if (_currentChat == null) return;

    _currentChat!.messages.add(
      ChatMessage(
        text: text,
        isUser: true,
      ),
    );

    notifyListeners();
  }

  void addAIMessage(String text) {
    if (_currentChat == null) return;

    _currentChat!.messages.add(
      ChatMessage(
        text: text,
        isUser: false,
      ),
    );

    notifyListeners();
  }

  void renameCurrentChat(String title) {
    if (_currentChat == null) return;

    _currentChat!.title = title;

    notifyListeners();
  }

  void deleteChat(String id) {
    _chats.removeWhere(
      (chat) => chat.id == id,
    );

    if (_chats.isEmpty) {
      createNewChat();
    } else {
      _currentChat = _chats.first;
    }

    notifyListeners();
  }
}
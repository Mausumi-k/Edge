import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/chat.dart';
import '../models/chat_message.dart';
import '../services/gemini_service.dart';

class ChatProvider extends ChangeNotifier {
 
  final Uuid _uuid = const Uuid();

  final List<Chat> _chats = [];

  Chat? _currentChat;

  bool _isLoading = false;

  List<Chat> get chats => _chats;

  Chat? get currentChat => _currentChat;

  bool get isLoading => _isLoading;

  List<ChatMessage> get messages =>
      _currentChat?.messages ?? <ChatMessage>[];

      void createNewChat() {
        final chat = Chat(
      id: _uuid.v4(),
      title: "New Chat",
      messages: [],
    );

    _chats.insert(0, chat);
    _currentChat = chat;

    notifyListeners();
  }

  void selectChat(Chat chat) {
    _currentChat = chat;
    notifyListeners();
  }

  void deleteChat(String chatId) {
    _chats.removeWhere((chat) => chat.id == chatId);

    if (_currentChat?.id == chatId) {
      if (_chats.isNotEmpty) {
        _currentChat = _chats.first;
      } else {
        _currentChat = null;
      }
    }

    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    if (_currentChat == null) {
      createNewChat();
    }

    final userMessage =ChatMessage(
    text: text.trim(),
    isUser: true,
    );

    _currentChat!.messages.add(userMessage);

    if (_currentChat!.messages.length == 1) {
      _currentChat!.title =
          text.length > 30 ? "${text.substring(0, 30)}..." : text;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final reply = await GeminiService.getResponse(text);

      final aiMessage = ChatMessage(
          text: reply,
          isUser: false,
        );

      _currentChat!.messages.add(aiMessage);
    } catch (e) {
      final errorMessage = ChatMessage(
        text: "Sorry, something went wrong.\n\n${e.toString()}",
        isUser: false,
        );
        _currentChat!.messages.add(errorMessage);
      }

    _isLoading = false;
    notifyListeners();
  }

  void renameCurrentChat(String title) {
    if (_currentChat == null) return;

    _currentChat!.title = title.trim();

    notifyListeners();
  }

  void renameChat(Chat chat, String title) {
  chat.title = title;
  notifyListeners();
}

  void clearCurrentChat() {
    if (_currentChat == null) return;

    _currentChat!.messages.clear();

    _currentChat!.title = "New Chat";

    notifyListeners();
  }

  void clearAllChats() {
    _chats.clear();
    _currentChat = null;
    notifyListeners();
  }
}
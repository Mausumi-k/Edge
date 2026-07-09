import 'chat_message.dart';

class Chat {
  final String id;
  String title;

  final List<ChatMessage> messages;

  Chat({
    required this.id,
    required this.title,
    required this.messages,
  });
}
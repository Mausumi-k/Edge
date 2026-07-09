import 'package:hive/hive.dart';

import 'chat_message.dart';

part 'chat.g.dart';

@HiveType(typeId: 1)
class Chat extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  List<ChatMessage> messages;

  Chat({
    required this.id,
    required this.title,
    required this.messages,
  });
}
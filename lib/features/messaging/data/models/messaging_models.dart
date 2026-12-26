import '../../domain/entities/messaging_entities.dart';

class ChatMessageModel extends ChatMessageEntity {
  const ChatMessageModel({
    required super.id,
    required super.sender,
    required super.text,
    required super.timestamp,
    required super.isMe,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'] as String? ?? '',
      sender: json['sender'] as String? ?? '',
      text: json['text'] as String? ?? '',
      timestamp: json['timestamp'] as String? ?? '',
      isMe: json['isMe'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender': sender,
      'text': text,
      'timestamp': timestamp,
      'isMe': isMe,
    };
  }
}

class MessageChannelModel extends MessageChannelEntity {
  const MessageChannelModel({
    required super.id,
    required super.name,
    required super.subtitle,
    required super.category,
    super.isOnline,
    super.unreadCount,
    required super.lastMessageTime,
    required super.messages,
  });

  factory MessageChannelModel.fromJson(Map<String, dynamic> json) {
    final rawMessages = json['messages'] as List<dynamic>? ?? [];
    return MessageChannelModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      category: json['category'] as String? ?? 'Courses',
      isOnline: json['isOnline'] as bool? ?? false,
      unreadCount: json['unreadCount'] as int? ?? 0,
      lastMessageTime: json['lastMessageTime'] as String? ?? '',
      messages: rawMessages
          .map((m) => ChatMessageModel.fromJson(m as Map<String, dynamic>))
          .toList(),
    );
  }
}

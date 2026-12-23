import 'package:equatable/equatable.dart';

class ChatMessageEntity extends Equatable {
  final String id;
  final String sender;
  final String text;
  final String timestamp;
  final bool isMe;

  const ChatMessageEntity({
    required this.id,
    required this.sender,
    required this.text,
    required this.timestamp,
    required this.isMe,
  });

  @override
  List<Object?> get props => [id, sender, text, timestamp, isMe];
}

class MessageChannelEntity extends Equatable {
  final String id;
  final String name;
  final String subtitle;
  final String category;
  final bool isOnline;
  final int unreadCount;
  final String lastMessageTime;
  final List<ChatMessageEntity> messages;

  const MessageChannelEntity({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    this.isOnline = false,
    this.unreadCount = 0,
    required this.lastMessageTime,
    required this.messages,
  });

  String get lastMessagePreview =>
      messages.isNotEmpty ? messages.last.text : 'No messages yet';

  MessageChannelEntity copyWith({
    String? id,
    String? name,
    String? subtitle,
    String? category,
    bool? isOnline,
    int? unreadCount,
    String? lastMessageTime,
    List<ChatMessageEntity>? messages,
  }) {
    return MessageChannelEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      category: category ?? this.category,
      isOnline: isOnline ?? this.isOnline,
      unreadCount: unreadCount ?? this.unreadCount,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      messages: messages ?? this.messages,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        subtitle,
        category,
        isOnline,
        unreadCount,
        lastMessageTime,
        messages,
      ];
}

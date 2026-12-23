import 'package:equatable/equatable.dart';

class NoticeEntity extends Equatable {
  final String id;
  final String title;
  final String summary;
  final String body;
  final String category;
  final String publishedAt;
  final String sender;
  final bool isUrgent;
  final bool isRead;
  final String? attachmentName;
  final String? attachmentSize;

  const NoticeEntity({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.category,
    required this.publishedAt,
    required this.sender,
    this.isUrgent = false,
    this.isRead = false,
    this.attachmentName,
    this.attachmentSize,
  });

  NoticeEntity copyWith({
    String? id,
    String? title,
    String? summary,
    String? body,
    String? category,
    String? publishedAt,
    String? sender,
    bool? isUrgent,
    bool? isRead,
    String? attachmentName,
    String? attachmentSize,
  }) {
    return NoticeEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      body: body ?? this.body,
      category: category ?? this.category,
      publishedAt: publishedAt ?? this.publishedAt,
      sender: sender ?? this.sender,
      isUrgent: isUrgent ?? this.isUrgent,
      isRead: isRead ?? this.isRead,
      attachmentName: attachmentName ?? this.attachmentName,
      attachmentSize: attachmentSize ?? this.attachmentSize,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        summary,
        body,
        category,
        publishedAt,
        sender,
        isUrgent,
        isRead,
        attachmentName,
        attachmentSize,
      ];
}

import '../../domain/entities/notice_entity.dart';

class NoticeModel extends NoticeEntity {
  const NoticeModel({
    required super.id,
    required super.title,
    required super.summary,
    required super.body,
    required super.category,
    required super.publishedAt,
    required super.sender,
    super.isUrgent,
    super.isRead,
    super.attachmentName,
    super.attachmentSize,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      body: json['body'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      publishedAt: json['publishedAt'] as String? ?? '',
      sender: json['sender'] as String? ?? 'University Administration',
      isUrgent: json['isUrgent'] as bool? ?? false,
      isRead: json['isRead'] as bool? ?? false,
      attachmentName: json['attachmentName'] as String?,
      attachmentSize: json['attachmentSize'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'body': body,
      'category': category,
      'publishedAt': publishedAt,
      'sender': sender,
      'isUrgent': isUrgent,
      'isRead': isRead,
      if (attachmentName != null) 'attachmentName': attachmentName,
      if (attachmentSize != null) 'attachmentSize': attachmentSize,
    };
  }
}

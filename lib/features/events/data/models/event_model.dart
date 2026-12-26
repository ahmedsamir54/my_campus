import '../../domain/entities/event_entity.dart';

class EventModel extends EventEntity {
  const EventModel({
    required super.id,
    required super.title,
    required super.category,
    required super.date,
    required super.time,
    required super.location,
    required super.organizer,
    required super.description,
    required super.spotsLabel,
    super.isRegistered,
    required super.ticketCode,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? 'Campus',
      date: json['date'] as String? ?? '',
      time: json['time'] as String? ?? '',
      location: json['location'] as String? ?? '',
      organizer: json['organizer'] as String? ?? '',
      description: json['description'] as String? ?? '',
      spotsLabel: json['spotsLabel'] as String? ?? '',
      isRegistered: json['isRegistered'] as bool? ?? false,
      ticketCode: json['ticketCode'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'date': date,
      'time': time,
      'location': location,
      'organizer': organizer,
      'description': description,
      'spotsLabel': spotsLabel,
      'isRegistered': isRegistered,
      'ticketCode': ticketCode,
    };
  }
}

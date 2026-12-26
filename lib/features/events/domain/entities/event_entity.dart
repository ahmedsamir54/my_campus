import 'package:equatable/equatable.dart';

class EventEntity extends Equatable {
  final String id;
  final String title;
  final String category;
  final String date;
  final String time;
  final String location;
  final String organizer;
  final String description;
  final String spotsLabel;
  final bool isRegistered;
  final String ticketCode;

  const EventEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    required this.location,
    required this.organizer,
    required this.description,
    required this.spotsLabel,
    this.isRegistered = false,
    required this.ticketCode,
  });

  EventEntity copyWith({
    String? id,
    String? title,
    String? category,
    String? date,
    String? time,
    String? location,
    String? organizer,
    String? description,
    String? spotsLabel,
    bool? isRegistered,
    String? ticketCode,
  }) {
    return EventEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location ?? this.location,
      organizer: organizer ?? this.organizer,
      description: description ?? this.description,
      spotsLabel: spotsLabel ?? this.spotsLabel,
      isRegistered: isRegistered ?? this.isRegistered,
      ticketCode: ticketCode ?? this.ticketCode,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        date,
        time,
        location,
        organizer,
        description,
        spotsLabel,
        isRegistered,
        ticketCode,
      ];
}

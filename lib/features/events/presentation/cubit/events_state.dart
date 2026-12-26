import 'package:equatable/equatable.dart';
import '../../domain/entities/event_entity.dart';

abstract class EventsState extends Equatable {
  const EventsState();

  @override
  List<Object?> get props => [];
}

class EventsInitial extends EventsState {}

class EventsLoading extends EventsState {}

class EventsLoaded extends EventsState {
  final List<EventEntity> allEvents;
  final String selectedCategory;

  const EventsLoaded({
    required this.allEvents,
    this.selectedCategory = 'All',
  });

  List<String> get categories {
    final cats = <String>{'All', 'Registered'};
    for (final event in allEvents) {
      cats.add(event.category);
    }
    return cats.toList();
  }

  List<EventEntity> get filteredEvents {
    if (selectedCategory == 'All') return allEvents;
    if (selectedCategory == 'Registered') {
      return allEvents.where((e) => e.isRegistered).toList();
    }
    return allEvents.where((e) => e.category == selectedCategory).toList();
  }

  int get registeredCount => allEvents.where((e) => e.isRegistered).length;

  EventsLoaded copyWith({
    List<EventEntity>? allEvents,
    String? selectedCategory,
  }) {
    return EventsLoaded(
      allEvents: allEvents ?? this.allEvents,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [allEvents, selectedCategory];
}

class EventsError extends EventsState {
  final String message;

  const EventsError({required this.message});

  @override
  List<Object?> get props => [message];
}

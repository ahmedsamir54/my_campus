import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_events_usecase.dart';
import '../../domain/usecases/toggle_event_registration_usecase.dart';
import 'events_state.dart';

class EventsCubit extends Cubit<EventsState> {
  final GetEventsUseCase getEventsUseCase;
  final ToggleEventRegistrationUseCase toggleEventRegistrationUseCase;

  EventsCubit({
    required this.getEventsUseCase,
    required this.toggleEventRegistrationUseCase,
  }) : super(EventsInitial());

  Future<void> loadEvents() async {
    emit(EventsLoading());
    final result = await getEventsUseCase(const NoParams());
    result.fold(
      (failure) => emit(EventsError(message: failure.message)),
      (events) => emit(EventsLoaded(allEvents: events)),
    );
  }

  void selectCategory(String category) {
    final current = state;
    if (current is! EventsLoaded) return;
    emit(current.copyWith(selectedCategory: category));
  }

  Future<bool> toggleRegistration(String eventId) async {
    final current = state;
    if (current is! EventsLoaded) return false;

    final target = current.allEvents.firstWhere((e) => e.id == eventId);
    final nextRegistered = !target.isRegistered;

    final result = await toggleEventRegistrationUseCase(
      ToggleEventRegistrationParams(
        eventId: eventId,
        isRegistered: nextRegistered,
      ),
    );

    return result.fold(
      (_) => false,
      (_) {
        final updated = current.allEvents.map((e) {
          if (e.id != eventId) return e;
          return e.copyWith(isRegistered: nextRegistered);
        }).toList();
        emit(current.copyWith(allEvents: updated));
        return true;
      },
    );
  }
}

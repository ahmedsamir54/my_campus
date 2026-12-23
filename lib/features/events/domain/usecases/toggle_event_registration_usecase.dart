import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/events_repository.dart';

class ToggleEventRegistrationParams extends Equatable {
  final String eventId;
  final bool isRegistered;

  const ToggleEventRegistrationParams({
    required this.eventId,
    required this.isRegistered,
  });

  @override
  List<Object?> get props => [eventId, isRegistered];
}

class ToggleEventRegistrationUseCase
    implements UseCase<void, ToggleEventRegistrationParams> {
  final EventsRepository repository;

  ToggleEventRegistrationUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(
    ToggleEventRegistrationParams params,
  ) async {
    return await repository.setEventRegistration(
      eventId: params.eventId,
      isRegistered: params.isRegistered,
    );
  }
}

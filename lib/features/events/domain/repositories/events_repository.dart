import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/event_entity.dart';

abstract class EventsRepository {
  Future<Either<Failure, List<EventEntity>>> getEvents();
  Future<Either<Failure, void>> setEventRegistration({
    required String eventId,
    required bool isRegistered,
  });
}

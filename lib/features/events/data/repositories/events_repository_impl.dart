import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/event_entity.dart';
import '../../domain/repositories/events_repository.dart';
import '../datasources/events_local_data_source.dart';
import '../datasources/events_remote_data_source.dart';

class EventsRepositoryImpl implements EventsRepository {
  final EventsRemoteDataSource remoteDataSource;
  final EventsLocalDataSource localDataSource;

  EventsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<EventEntity>>> getEvents() async {
    try {
      final events = await remoteDataSource.getEvents();
      final registeredIds = await localDataSource.getRegisteredEventIds();

      final merged = events.map((event) {
        if (registeredIds.contains(event.id)) {
          return event.copyWith(isRegistered: true);
        }
        return event;
      }).toList();

      return Right(merged);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setEventRegistration({
    required String eventId,
    required bool isRegistered,
  }) async {
    try {
      await localDataSource.setEventRegistered(
        eventId: eventId,
        isRegistered: isRegistered,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }
}

import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/assignment_entity.dart';
import '../../domain/repositories/assignments_repository.dart';
import '../datasources/assignments_local_data_source.dart';
import '../datasources/assignments_remote_data_source.dart';

class AssignmentsRepositoryImpl implements AssignmentsRepository {
  final AssignmentsRemoteDataSource remoteDataSource;
  final AssignmentsLocalDataSource localDataSource;

  AssignmentsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<AssignmentEntity>>> getAssignments() async {
    try {
      final assignments = await remoteDataSource.getAssignments();
      final submittedIds = await localDataSource.getSubmittedAssignmentIds();

      final merged = assignments.map((item) {
        if (submittedIds.contains(item.id)) {
          return item.copyWith(
            status: 'Submitted',
            dueLabel: 'Submitted just now',
          );
        }
        return item;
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
  Future<Either<Failure, void>> submitAssignment(String assignmentId) async {
    try {
      await localDataSource.markAssignmentSubmitted(assignmentId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }
}

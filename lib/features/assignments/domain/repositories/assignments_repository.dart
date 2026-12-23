import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/assignment_entity.dart';

abstract class AssignmentsRepository {
  Future<Either<Failure, List<AssignmentEntity>>> getAssignments();
  Future<Either<Failure, void>> submitAssignment(String assignmentId);
}

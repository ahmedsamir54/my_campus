import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/assignments_repository.dart';

class SubmitAssignmentUseCase implements UseCase<void, String> {
  final AssignmentsRepository repository;

  SubmitAssignmentUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(String assignmentId) async {
    return await repository.submitAssignment(assignmentId);
  }
}

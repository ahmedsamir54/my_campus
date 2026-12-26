import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/assignment_entity.dart';
import '../repositories/assignments_repository.dart';

class GetAssignmentsUseCase
    implements UseCase<List<AssignmentEntity>, NoParams> {
  final AssignmentsRepository repository;

  GetAssignmentsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<AssignmentEntity>>> call(NoParams params) async {
    return await repository.getAssignments();
  }
}

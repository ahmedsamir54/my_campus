import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/academics_entities.dart';
import '../repositories/academics_repository.dart';

class GetAcademicsDataUseCase
    implements UseCase<AcademicsDataEntity, NoParams> {
  final AcademicsRepository repository;

  GetAcademicsDataUseCase({required this.repository});

  @override
  Future<Either<Failure, AcademicsDataEntity>> call(NoParams params) async {
    return await repository.getAcademicsData();
  }
}

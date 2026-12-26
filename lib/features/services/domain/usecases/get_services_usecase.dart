import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/campus_service_entity.dart';
import '../repositories/services_repository.dart';

class GetServicesUseCase
    implements UseCase<List<CampusServiceEntity>, NoParams> {
  final ServicesRepository repository;

  GetServicesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<CampusServiceEntity>>> call(
    NoParams params,
  ) async {
    return await repository.getServices();
  }
}

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/campus_service_entity.dart';

abstract class ServicesRepository {
  Future<Either<Failure, List<CampusServiceEntity>>> getServices();
}

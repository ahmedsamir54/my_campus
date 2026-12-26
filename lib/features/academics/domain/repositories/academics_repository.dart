import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/academics_entities.dart';

abstract class AcademicsRepository {
  Future<Either<Failure, AcademicsDataEntity>> getAcademicsData();
}

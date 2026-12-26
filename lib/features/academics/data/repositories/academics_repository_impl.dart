import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/academics_entities.dart';
import '../../domain/repositories/academics_repository.dart';
import '../datasources/academics_remote_data_source.dart';

class AcademicsRepositoryImpl implements AcademicsRepository {
  final AcademicsRemoteDataSource remoteDataSource;

  AcademicsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AcademicsDataEntity>> getAcademicsData() async {
    try {
      final data = await remoteDataSource.getAcademicsData();
      return Right(data);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}

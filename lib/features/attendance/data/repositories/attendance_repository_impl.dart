import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/attendance_entities.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../../domain/services/attendance_calculator.dart';
import '../datasources/attendance_local_data_source.dart';
import '../datasources/attendance_remote_data_source.dart';
import '../models/attendance_models.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceRemoteDataSource remoteDataSource;
  final AttendanceLocalDataSource localDataSource;
  final AttendanceCalculator calculator;

  AttendanceRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    this.calculator = const AttendanceCalculator(),
  });

  @override
  Future<Either<Failure, AttendanceDataEntity>> getAttendanceData() async {
    try {
      // 1. Fetch remote data (asset-based REST API simulation)
      final remoteData = await remoteDataSource.getAttendanceData();

      // 2. Cache locally
      await localDataSource.cacheAttendanceData(remoteData);

      // 3. Apply any existing cached simulations
      final simulations = await localDataSource.getCachedSimulations();
      if (simulations != null && simulations.isNotEmpty) {
        return Right(
          calculator.applySimulations(
            baseData: remoteData,
            hypotheticalSkips: simulations,
          ),
        );
      }

      return Right(remoteData);
    } on ServerException catch (e) {
      // Offline fallback: serve from local storage cache
      try {
        final cachedData = await localDataSource.getCachedAttendanceData();
        if (cachedData != null) {
          final simulations = await localDataSource.getCachedSimulations();
          if (simulations != null && simulations.isNotEmpty) {
            return Right(
              calculator.applySimulations(
                baseData: cachedData,
                hypotheticalSkips: simulations,
              ),
            );
          }
          return Right(cachedData);
        }
      } catch (_) {}

      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AttendanceDataEntity>> simulateAbsence({
    required Map<String, int> hypotheticalSkips,
  }) async {
    try {
      // 1. Save or clear simulation state
      final hasSkips = hypotheticalSkips.values.any((val) => val > 0);
      if (hasSkips) {
        await localDataSource.cacheSimulations(hypotheticalSkips);
      } else {
        await localDataSource.clearSimulations();
      }

      // 2. Retrieve base attendance data
      AttendanceDataModel? baseData =
          await localDataSource.getCachedAttendanceData();
      baseData ??= await remoteDataSource.getAttendanceData();

      // 3. Compute simulated projection via domain calculator
      final simulatedEntity = calculator.applySimulations(
        baseData: baseData,
        hypotheticalSkips: hypotheticalSkips,
      );
      return Right(simulatedEntity);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}

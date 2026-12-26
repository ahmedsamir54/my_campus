import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/notices_local_data_source.dart';
import '../datasources/notices_remote_data_source.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  final NoticesRemoteDataSource remoteDataSource;
  final NoticesLocalDataSource localDataSource;

  NoticesRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<NoticeEntity>>> getNotices() async {
    try {
      final notices = await remoteDataSource.getNotices();
      final readIds = await localDataSource.getReadNoticeIds();

      final merged = notices
          .map((n) => readIds.contains(n.id) ? n.copyWith(isRead: true) : n)
          .toList();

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
  Future<Either<Failure, void>> markNoticeRead(String noticeId) async {
    try {
      await localDataSource.markNoticeRead(noticeId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }
}

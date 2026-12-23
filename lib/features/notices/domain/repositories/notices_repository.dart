import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/notice_entity.dart';

abstract class NoticesRepository {
  Future<Either<Failure, List<NoticeEntity>>> getNotices();
  Future<Either<Failure, void>> markNoticeRead(String noticeId);
}

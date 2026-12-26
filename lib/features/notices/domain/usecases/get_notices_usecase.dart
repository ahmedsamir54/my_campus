import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/notice_entity.dart';
import '../repositories/notices_repository.dart';

class GetNoticesUseCase implements UseCase<List<NoticeEntity>, NoParams> {
  final NoticesRepository repository;

  GetNoticesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<NoticeEntity>>> call(NoParams params) async {
    return await repository.getNotices();
  }
}

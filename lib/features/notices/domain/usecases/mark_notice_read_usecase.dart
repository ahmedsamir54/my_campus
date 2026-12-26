import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/notices_repository.dart';

class MarkNoticeReadUseCase implements UseCase<void, String> {
  final NoticesRepository repository;

  MarkNoticeReadUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(String noticeId) async {
    return await repository.markNoticeRead(noticeId);
  }
}

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/messaging_repository.dart';

class MarkChannelReadUseCase implements UseCase<void, String> {
  final MessagingRepository repository;

  MarkChannelReadUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(String channelId) async {
    return await repository.markChannelRead(channelId);
  }
}

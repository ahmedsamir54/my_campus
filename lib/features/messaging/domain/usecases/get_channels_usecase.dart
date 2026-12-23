import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/messaging_entities.dart';
import '../repositories/messaging_repository.dart';

class GetChannelsUseCase
    implements UseCase<List<MessageChannelEntity>, NoParams> {
  final MessagingRepository repository;

  GetChannelsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<MessageChannelEntity>>> call(
    NoParams params,
  ) async {
    return await repository.getChannels();
  }
}

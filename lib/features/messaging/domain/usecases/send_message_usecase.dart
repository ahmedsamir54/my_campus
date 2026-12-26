import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/messaging_entities.dart';
import '../repositories/messaging_repository.dart';

class SendMessageParams extends Equatable {
  final String channelId;
  final String text;

  const SendMessageParams({
    required this.channelId,
    required this.text,
  });

  @override
  List<Object?> get props => [channelId, text];
}

class SendMessageUseCase
    implements UseCase<ChatMessageEntity, SendMessageParams> {
  final MessagingRepository repository;

  SendMessageUseCase({required this.repository});

  @override
  Future<Either<Failure, ChatMessageEntity>> call(
    SendMessageParams params,
  ) async {
    return await repository.sendMessage(
      channelId: params.channelId,
      text: params.text,
    );
  }
}

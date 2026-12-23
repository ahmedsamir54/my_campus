import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/messaging_entities.dart';

abstract class MessagingRepository {
  Future<Either<Failure, List<MessageChannelEntity>>> getChannels();
  Future<Either<Failure, ChatMessageEntity>> sendMessage({
    required String channelId,
    required String text,
  });
  Future<Either<Failure, void>> markChannelRead(String channelId);
}

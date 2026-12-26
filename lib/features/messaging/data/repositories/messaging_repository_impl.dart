import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/messaging_entities.dart';
import '../../domain/repositories/messaging_repository.dart';
import '../datasources/messaging_local_data_source.dart';
import '../datasources/messaging_remote_data_source.dart';
import '../models/messaging_models.dart';

class MessagingRepositoryImpl implements MessagingRepository {
  final MessagingRemoteDataSource remoteDataSource;
  final MessagingLocalDataSource localDataSource;

  MessagingRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<MessageChannelEntity>>> getChannels() async {
    try {
      final channels = await remoteDataSource.getChannels();
      final sentByChannel = await localDataSource.getSentMessagesByChannel();
      final readIds = await localDataSource.getReadChannelIds();

      final merged = channels.map((channel) {
        final extraMessages = sentByChannel[channel.id] ?? const [];
        final combinedMessages = [...channel.messages, ...extraMessages];
        final unreadCount =
            readIds.contains(channel.id) ? 0 : channel.unreadCount;
        final lastTime = extraMessages.isNotEmpty
            ? extraMessages.last.timestamp
            : channel.lastMessageTime;

        return channel.copyWith(
          messages: combinedMessages,
          unreadCount: unreadCount,
          lastMessageTime: lastTime,
        );
      }).toList();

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
  Future<Either<Failure, ChatMessageEntity>> sendMessage({
    required String channelId,
    required String text,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return const Left(ValidationFailure(message: 'Message cannot be empty.'));
    }

    try {
      final now = DateTime.now();
      final hour12 = now.hour == 0
          ? 12
          : (now.hour > 12 ? now.hour - 12 : now.hour);
      final minute = now.minute.toString().padLeft(2, '0');
      final period = now.hour >= 12 ? 'PM' : 'AM';

      final message = ChatMessageModel(
        id: 'local_${now.microsecondsSinceEpoch}',
        sender: 'You',
        text: trimmed,
        timestamp: '$hour12:$minute $period',
        isMe: true,
      );

      await localDataSource.saveSentMessage(
        channelId: channelId,
        message: message,
      );
      await localDataSource.markChannelRead(channelId);
      return Right(message);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markChannelRead(String channelId) async {
    try {
      await localDataSource.markChannelRead(channelId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }
}

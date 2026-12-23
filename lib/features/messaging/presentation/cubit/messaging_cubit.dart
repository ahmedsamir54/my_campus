import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_channels_usecase.dart';
import '../../domain/usecases/mark_channel_read_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import 'messaging_state.dart';

class MessagingCubit extends Cubit<MessagingState> {
  final GetChannelsUseCase getChannelsUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final MarkChannelReadUseCase markChannelReadUseCase;

  MessagingCubit({
    required this.getChannelsUseCase,
    required this.sendMessageUseCase,
    required this.markChannelReadUseCase,
  }) : super(MessagingInitial());

  Future<void> loadChannels() async {
    emit(MessagingLoading());
    final result = await getChannelsUseCase(const NoParams());
    result.fold(
      (failure) => emit(MessagingError(message: failure.message)),
      (channels) => emit(MessagingLoaded(allChannels: channels)),
    );
  }

  void selectCategory(String category) {
    final current = state;
    if (current is! MessagingLoaded) return;
    emit(current.copyWith(selectedCategory: category));
  }

  Future<void> markChannelRead(String channelId) async {
    final current = state;
    if (current is! MessagingLoaded) return;

    final updated = current.allChannels
        .map((c) => c.id == channelId ? c.copyWith(unreadCount: 0) : c)
        .toList();
    emit(current.copyWith(allChannels: updated));

    await markChannelReadUseCase(channelId);
  }

  Future<bool> sendMessage({
    required String channelId,
    required String text,
  }) async {
    final current = state;
    if (current is! MessagingLoaded) return false;

    final result = await sendMessageUseCase(
      SendMessageParams(channelId: channelId, text: text),
    );

    return result.fold(
      (failure) {
        emit(current.copyWith(actionError: failure.message));
        return false;
      },
      (message) {
        final updated = current.allChannels.map((c) {
          if (c.id != channelId) return c;
          return c.copyWith(
            unreadCount: 0,
            lastMessageTime: message.timestamp,
            messages: [...c.messages, message],
          );
        }).toList();
        emit(current.copyWith(allChannels: updated));
        return true;
      },
    );
  }
}

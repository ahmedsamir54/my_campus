import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_notices_usecase.dart';
import '../../domain/usecases/mark_notice_read_usecase.dart';
import 'notices_state.dart';

class NoticesCubit extends Cubit<NoticesState> {
  final GetNoticesUseCase getNoticesUseCase;
  final MarkNoticeReadUseCase markNoticeReadUseCase;

  NoticesCubit({
    required this.getNoticesUseCase,
    required this.markNoticeReadUseCase,
  }) : super(NoticesInitial());

  Future<void> loadNotices() async {
    emit(NoticesLoading());
    final result = await getNoticesUseCase(const NoParams());
    result.fold(
      (failure) => emit(NoticesError(message: failure.message)),
      (notices) => emit(NoticesLoaded(allNotices: notices)),
    );
  }

  void selectCategory(String category) {
    final current = state;
    if (current is! NoticesLoaded) return;
    emit(current.copyWith(selectedCategory: category));
  }

  Future<void> markAsRead(String noticeId) async {
    final current = state;
    if (current is! NoticesLoaded) return;

    final updated = current.allNotices
        .map((n) => n.id == noticeId ? n.copyWith(isRead: true) : n)
        .toList();
    emit(current.copyWith(allNotices: updated));

    await markNoticeReadUseCase(noticeId);
  }
}

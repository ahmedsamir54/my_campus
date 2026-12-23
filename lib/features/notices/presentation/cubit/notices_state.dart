import 'package:equatable/equatable.dart';
import '../../domain/entities/notice_entity.dart';

abstract class NoticesState extends Equatable {
  const NoticesState();

  @override
  List<Object?> get props => [];
}

class NoticesInitial extends NoticesState {}

class NoticesLoading extends NoticesState {}

class NoticesLoaded extends NoticesState {
  final List<NoticeEntity> allNotices;
  final String selectedCategory;

  const NoticesLoaded({
    required this.allNotices,
    this.selectedCategory = 'All',
  });

  List<String> get categories {
    final cats = <String>{'All'};
    for (final notice in allNotices) {
      cats.add(notice.category);
    }
    return cats.toList();
  }

  List<NoticeEntity> get filteredNotices {
    if (selectedCategory == 'All') return allNotices;
    return allNotices
        .where((n) => n.category == selectedCategory)
        .toList();
  }

  int get unreadCount => allNotices.where((n) => !n.isRead).length;

  NoticesLoaded copyWith({
    List<NoticeEntity>? allNotices,
    String? selectedCategory,
  }) {
    return NoticesLoaded(
      allNotices: allNotices ?? this.allNotices,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [allNotices, selectedCategory];
}

class NoticesError extends NoticesState {
  final String message;

  const NoticesError({required this.message});

  @override
  List<Object?> get props => [message];
}

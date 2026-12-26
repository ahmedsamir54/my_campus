import 'package:equatable/equatable.dart';
import '../../domain/entities/messaging_entities.dart';

abstract class MessagingState extends Equatable {
  const MessagingState();

  @override
  List<Object?> get props => [];
}

class MessagingInitial extends MessagingState {}

class MessagingLoading extends MessagingState {}

class MessagingLoaded extends MessagingState {
  final List<MessageChannelEntity> allChannels;
  final String selectedCategory;
  final String? actionError;

  const MessagingLoaded({
    required this.allChannels,
    this.selectedCategory = 'All',
    this.actionError,
  });

  List<String> get categories {
    final cats = <String>{'All'};
    for (final channel in allChannels) {
      cats.add(channel.category);
    }
    return cats.toList();
  }

  List<MessageChannelEntity> get filteredChannels {
    if (selectedCategory == 'All') return allChannels;
    return allChannels
        .where((c) => c.category == selectedCategory)
        .toList();
  }

  int get totalUnread =>
      allChannels.fold<int>(0, (sum, c) => sum + c.unreadCount);

  MessagingLoaded copyWith({
    List<MessageChannelEntity>? allChannels,
    String? selectedCategory,
    String? actionError,
  }) {
    return MessagingLoaded(
      allChannels: allChannels ?? this.allChannels,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      actionError: actionError,
    );
  }

  @override
  List<Object?> get props => [allChannels, selectedCategory, actionError];
}

class MessagingError extends MessagingState {
  final String message;

  const MessagingError({required this.message});

  @override
  List<Object?> get props => [message];
}

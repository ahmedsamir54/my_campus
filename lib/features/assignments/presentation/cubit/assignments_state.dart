import 'package:equatable/equatable.dart';
import '../../domain/entities/assignment_entity.dart';

abstract class AssignmentsState extends Equatable {
  const AssignmentsState();

  @override
  List<Object?> get props => [];
}

class AssignmentsInitial extends AssignmentsState {}

class AssignmentsLoading extends AssignmentsState {}

class AssignmentsLoaded extends AssignmentsState {
  final List<AssignmentEntity> allAssignments;
  final String selectedStatus;

  const AssignmentsLoaded({
    required this.allAssignments,
    this.selectedStatus = 'All',
  });

  static const List<String> filters = [
    'All',
    'Pending',
    'Submitted',
    'Overdue',
  ];

  List<AssignmentEntity> get filteredAssignments {
    if (selectedStatus == 'All') return allAssignments;
    return allAssignments
        .where((a) => a.status == selectedStatus)
        .toList();
  }

  int get pendingCount =>
      allAssignments.where((a) => a.status == 'Pending').length;
  int get submittedCount =>
      allAssignments.where((a) => a.status == 'Submitted').length;
  int get overdueCount =>
      allAssignments.where((a) => a.status == 'Overdue').length;

  AssignmentsLoaded copyWith({
    List<AssignmentEntity>? allAssignments,
    String? selectedStatus,
  }) {
    return AssignmentsLoaded(
      allAssignments: allAssignments ?? this.allAssignments,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [allAssignments, selectedStatus];
}

class AssignmentsError extends AssignmentsState {
  final String message;

  const AssignmentsError({required this.message});

  @override
  List<Object?> get props => [message];
}

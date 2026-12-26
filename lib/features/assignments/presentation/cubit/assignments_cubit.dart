import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_assignments_usecase.dart';
import '../../domain/usecases/submit_assignment_usecase.dart';
import 'assignments_state.dart';

class AssignmentsCubit extends Cubit<AssignmentsState> {
  final GetAssignmentsUseCase getAssignmentsUseCase;
  final SubmitAssignmentUseCase submitAssignmentUseCase;

  AssignmentsCubit({
    required this.getAssignmentsUseCase,
    required this.submitAssignmentUseCase,
  }) : super(AssignmentsInitial());

  Future<void> loadAssignments() async {
    emit(AssignmentsLoading());
    final result = await getAssignmentsUseCase(const NoParams());
    result.fold(
      (failure) => emit(AssignmentsError(message: failure.message)),
      (assignments) => emit(AssignmentsLoaded(allAssignments: assignments)),
    );
  }

  void selectFilter(String status) {
    final current = state;
    if (current is! AssignmentsLoaded) return;
    emit(current.copyWith(selectedStatus: status));
  }

  Future<bool> submitAssignment(String assignmentId) async {
    final current = state;
    if (current is! AssignmentsLoaded) return false;

    final result = await submitAssignmentUseCase(assignmentId);
    return result.fold(
      (_) => false,
      (_) {
        final updated = current.allAssignments.map((item) {
          if (item.id != assignmentId) return item;
          return item.copyWith(
            status: 'Submitted',
            dueLabel: 'Submitted just now',
          );
        }).toList();
        emit(current.copyWith(allAssignments: updated));
        return true;
      },
    );
  }
}

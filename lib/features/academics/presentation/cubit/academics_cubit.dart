import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/services/gpa_calculator.dart';
import '../../domain/usecases/get_academics_data_usecase.dart';
import 'academics_state.dart';

class AcademicsCubit extends Cubit<AcademicsState> {
  final GetAcademicsDataUseCase getAcademicsDataUseCase;
  final GpaCalculator gpaCalculator;

  AcademicsCubit({
    required this.getAcademicsDataUseCase,
    this.gpaCalculator = const GpaCalculator(),
  }) : super(AcademicsInitial());

  Future<void> loadAcademics() async {
    emit(AcademicsLoading());
    final result = await getAcademicsDataUseCase(const NoParams());
    result.fold(
      (failure) => emit(AcademicsError(message: failure.message)),
      (data) {
        final initialTarget = data.cgpa;
        final projected = gpaCalculator.projectCgpa(
          currentCgpa: data.cgpa,
          earnedCredits: data.earnedCredits,
          termCredits: data.currentTermCredits,
          projectedTermGpa: initialTarget,
          maxGpa: data.maxGpa,
        );
        emit(
          AcademicsLoaded(
            data: data,
            targetTermGpa: initialTarget,
            projectedCgpa: projected,
          ),
        );
      },
    );
  }

  void updateTargetTermGpa(double targetGpa) {
    final current = state;
    if (current is! AcademicsLoaded) return;

    final projected = gpaCalculator.projectCgpa(
      currentCgpa: current.data.cgpa,
      earnedCredits: current.data.earnedCredits,
      termCredits: current.data.currentTermCredits,
      projectedTermGpa: targetGpa,
      maxGpa: current.data.maxGpa,
    );

    emit(
      current.copyWith(
        targetTermGpa: targetGpa,
        projectedCgpa: projected,
      ),
    );
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/features/academics/data/datasources/academics_remote_data_source.dart';
import 'package:my_campus/features/academics/data/models/academics_models.dart';
import 'package:my_campus/features/academics/data/repositories/academics_repository_impl.dart';
import 'package:my_campus/features/academics/domain/services/gpa_calculator.dart';
import 'package:my_campus/features/academics/domain/usecases/get_academics_data_usecase.dart';
import 'package:my_campus/features/academics/presentation/cubit/academics_cubit.dart';
import 'package:my_campus/features/academics/presentation/cubit/academics_state.dart';

class _FakeAcademicsRemoteDataSource implements AcademicsRemoteDataSource {
  final AcademicsDataModel data;
  _FakeAcademicsRemoteDataSource(this.data);

  @override
  Future<AcademicsDataModel> getAcademicsData() async => data;
}

void main() {
  test('GpaCalculator projects cumulative GPA accurately', () {
    const calculator = GpaCalculator();
    final projected = calculator.projectCgpa(
      currentCgpa: 3.80,
      earnedCredits: 90,
      termCredits: 10,
      projectedTermGpa: 4.0,
    );
    expect(projected, 3.82);
  });

  test('AcademicsCubit loads data and updates projected CGPA', () async {
    const model = AcademicsDataModel(
      cgpa: 3.80,
      maxGpa: 4.0,
      earnedCredits: 90,
      totalCredits: 136,
      currentTermCredits: 10,
      academicStanding: "Dean's List",
      semesters: [
        SemesterGpaModel(label: 'S1', term: 'Fall', gpa: 3.70, credits: 15),
        SemesterGpaModel(label: 'S2', term: 'Spring', gpa: 3.90, credits: 15),
      ],
      courses: [
        CourseGradeModel(
          code: 'CS301',
          title: 'Networks',
          credits: 3,
          grade: 'A',
          points: 4.0,
        ),
      ],
    );

    final repo = AcademicsRepositoryImpl(
      remoteDataSource: _FakeAcademicsRemoteDataSource(model),
    );
    final cubit = AcademicsCubit(
      getAcademicsDataUseCase: GetAcademicsDataUseCase(repository: repo),
    );

    await cubit.loadAcademics();
    expect(cubit.state, isA<AcademicsLoaded>());

    cubit.updateTargetTermGpa(4.0);
    final loaded = cubit.state as AcademicsLoaded;
    expect(loaded.targetTermGpa, 4.0);
    expect(loaded.projectedCgpa, 3.82);

    await cubit.close();
  });
}

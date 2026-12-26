import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/core/constants/storage_keys.dart';
import 'package:my_campus/features/assignments/data/datasources/assignments_local_data_source.dart';
import 'package:my_campus/features/assignments/data/datasources/assignments_remote_data_source.dart';
import 'package:my_campus/features/assignments/data/models/assignment_model.dart';
import 'package:my_campus/features/assignments/data/repositories/assignments_repository_impl.dart';
import 'package:my_campus/features/assignments/domain/usecases/get_assignments_usecase.dart';
import 'package:my_campus/features/assignments/domain/usecases/submit_assignment_usecase.dart';
import 'package:my_campus/features/assignments/presentation/cubit/assignments_cubit.dart';
import 'package:my_campus/features/assignments/presentation/cubit/assignments_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAssignmentsRemoteDataSource implements AssignmentsRemoteDataSource {
  final List<AssignmentModel> items;
  _FakeAssignmentsRemoteDataSource(this.items);

  @override
  Future<List<AssignmentModel>> getAssignments() async => items;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<AssignmentModel> sampleItems;
  late AssignmentsLocalDataSourceImpl localDataSource;
  late AssignmentsRepositoryImpl repository;
  late AssignmentsCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    sampleItems = const [
      AssignmentModel(
        id: 'asg_1',
        courseCode: 'CS301',
        courseTitle: 'Computer Networks',
        title: 'Lab 4: Wireshark',
        description: 'Capture TCP handshake.',
        dueDate: 'Oct 15, 2026',
        dueLabel: 'Due in 2 days',
        points: 20,
        status: 'Pending',
        weight: '10%',
      ),
      AssignmentModel(
        id: 'asg_2',
        courseCode: 'DB204',
        courseTitle: 'Database Systems',
        title: 'ER Diagram',
        description: 'Normalize schema.',
        dueDate: 'Oct 08, 2026',
        dueLabel: 'Overdue by 5 days',
        points: 15,
        status: 'Overdue',
        weight: '5%',
      ),
    ];

    localDataSource = AssignmentsLocalDataSourceImpl(sharedPreferences: prefs);
    repository = AssignmentsRepositoryImpl(
      remoteDataSource: _FakeAssignmentsRemoteDataSource(sampleItems),
      localDataSource: localDataSource,
    );
    cubit = AssignmentsCubit(
      getAssignmentsUseCase: GetAssignmentsUseCase(repository: repository),
      submitAssignmentUseCase: SubmitAssignmentUseCase(repository: repository),
    );
  });

  tearDown(() => cubit.close());

  test('AssignmentsCubit loads, filters, and submits with persistence',
      () async {
    await cubit.loadAssignments();
    expect(cubit.state, isA<AssignmentsLoaded>());

    var loaded = cubit.state as AssignmentsLoaded;
    expect(loaded.pendingCount, 1);
    expect(loaded.overdueCount, 1);
    expect(loaded.submittedCount, 0);

    cubit.selectFilter('Overdue');
    loaded = cubit.state as AssignmentsLoaded;
    expect(loaded.filteredAssignments.length, 1);
    expect(loaded.filteredAssignments.first.id, 'asg_2');

    final ok = await cubit.submitAssignment('asg_1');
    expect(ok, isTrue);

    loaded = cubit.state as AssignmentsLoaded;
    expect(loaded.pendingCount, 0);
    expect(loaded.submittedCount, 1);

    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getStringList(StorageKeys.submittedAssignmentIds),
      contains('asg_1'),
    );
  });
}

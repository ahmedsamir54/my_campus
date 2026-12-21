import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/core/error/failures.dart';
import 'package:my_campus/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:my_campus/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:my_campus/features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import 'package:my_campus/features/dashboard/domain/usecases/register_event_usecase.dart';
import 'package:my_campus/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:my_campus/features/dashboard/presentation/cubit/dashboard_state.dart';

class _FakeDashboardRepository implements DashboardRepository {
  final DashboardDataEntity data;
  bool shouldFailRegister = false;

  _FakeDashboardRepository(this.data);

  @override
  Future<Either<Failure, DashboardDataEntity>> getDashboardData() async {
    return Right(data);
  }

  @override
  Future<Either<Failure, DashboardDataEntity>> registerEvent(
    String eventId,
  ) async {
    if (shouldFailRegister) {
      return const Left(ServerFailure(message: 'Registration failed'));
    }
    return Right(
      data.copyWith(
        featuredEvent: data.featuredEvent.copyWith(isRegistered: true),
      ),
    );
  }
}

void main() {
  late DashboardDataEntity sampleData;
  late _FakeDashboardRepository repository;
  late DashboardCubit cubit;

  setUp(() {
    sampleData = const DashboardDataEntity(
      studentName: 'Ahmed Samir',
      studentStatus: 'Active',
      semester: 'Fall 2026',
      weather: '24°C',
      notificationCount: 3,
      nextClass: NextClassEntity(
        courseTitle: 'Algorithms',
        room: 'Hall A-1',
        instructor: 'Dr. Vance',
        startTime: '10:00 AM',
        countdown: 'In 15m',
      ),
      quickActions: [],
      featuredEvent: FeaturedEventEntity(
        id: 'evt_1',
        categoryTag: 'Hackathon',
        deadlineBadge: '2 days left',
        title: 'AI Hackathon 2026',
        description: 'Campus innovation challenge',
        audience: 'All students',
        buttonLabel: 'Register',
      ),
    );
    repository = _FakeDashboardRepository(sampleData);
    cubit = DashboardCubit(
      getDashboardDataUseCase: GetDashboardDataUseCase(repository: repository),
      registerEventUseCase: RegisterEventUseCase(repository: repository),
    );
  });

  tearDown(() => cubit.close());

  test('loadDashboard emits DashboardLoaded', () async {
    await cubit.loadDashboard();
    expect(cubit.state, isA<DashboardLoaded>());
    final loaded = cubit.state as DashboardLoaded;
    expect(loaded.data.studentName, 'Ahmed Samir');
    expect(loaded.registrationError, isNull);
  });

  test('registerEvent failure keeps DashboardLoaded with registrationError',
      () async {
    await cubit.loadDashboard();
    repository.shouldFailRegister = true;

    await cubit.registerEvent('evt_1');

    expect(cubit.state, isA<DashboardLoaded>());
    final loaded = cubit.state as DashboardLoaded;
    expect(loaded.data.featuredEvent.isRegistered, isFalse);
    expect(loaded.registrationError, 'Registration failed');
  });

  test('registerEvent success updates featuredEvent and clears error',
      () async {
    await cubit.loadDashboard();
    await cubit.registerEvent('evt_1');

    expect(cubit.state, isA<DashboardLoaded>());
    final loaded = cubit.state as DashboardLoaded;
    expect(loaded.data.featuredEvent.isRegistered, isTrue);
    expect(loaded.registrationError, isNull);
  });
}

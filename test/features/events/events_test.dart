import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/core/constants/storage_keys.dart';
import 'package:my_campus/features/events/data/datasources/events_local_data_source.dart';
import 'package:my_campus/features/events/data/datasources/events_remote_data_source.dart';
import 'package:my_campus/features/events/data/models/event_model.dart';
import 'package:my_campus/features/events/data/repositories/events_repository_impl.dart';
import 'package:my_campus/features/events/domain/usecases/get_events_usecase.dart';
import 'package:my_campus/features/events/domain/usecases/toggle_event_registration_usecase.dart';
import 'package:my_campus/features/events/presentation/cubit/events_cubit.dart';
import 'package:my_campus/features/events/presentation/cubit/events_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeEventsRemoteDataSource implements EventsRemoteDataSource {
  final List<EventModel> events;
  _FakeEventsRemoteDataSource(this.events);

  @override
  Future<List<EventModel>> getEvents() async => events;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<EventModel> sampleEvents;
  late EventsCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    sampleEvents = const [
      EventModel(
        id: 'evt_1',
        title: 'AI Hackathon',
        category: 'Tech',
        date: 'Oct 24, 2026',
        time: '09:00 AM',
        location: 'Hall A',
        organizer: 'CS Club',
        description: 'Hackathon',
        spotsLabel: '10 left',
        isRegistered: false,
        ticketCode: 'code_1',
      ),
      EventModel(
        id: 'evt_2',
        title: 'Football Opening',
        category: 'Sports',
        date: 'Nov 06, 2026',
        time: '04:30 PM',
        location: 'Pitch',
        organizer: 'Athletics',
        description: 'Match',
        spotsLabel: 'Free',
        isRegistered: true,
        ticketCode: 'code_2',
      ),
    ];

    final local = EventsLocalDataSourceImpl(sharedPreferences: prefs);
    final repo = EventsRepositoryImpl(
      remoteDataSource: _FakeEventsRemoteDataSource(sampleEvents),
      localDataSource: local,
    );
    cubit = EventsCubit(
      getEventsUseCase: GetEventsUseCase(repository: repo),
      toggleEventRegistrationUseCase:
          ToggleEventRegistrationUseCase(repository: repo),
    );
  });

  tearDown(() => cubit.close());

  test('EventsCubit loads, filters, and toggles RSVP with persistence',
      () async {
    await cubit.loadEvents();
    expect(cubit.state, isA<EventsLoaded>());

    var loaded = cubit.state as EventsLoaded;
    expect(loaded.registeredCount, 1);

    cubit.selectCategory('Tech');
    loaded = cubit.state as EventsLoaded;
    expect(loaded.filteredEvents.length, 1);
    expect(loaded.filteredEvents.first.id, 'evt_1');

    final ok = await cubit.toggleRegistration('evt_1');
    expect(ok, isTrue);

    loaded = cubit.state as EventsLoaded;
    expect(loaded.registeredCount, 2);

    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getStringList(StorageKeys.registeredEventIds),
      contains('evt_1'),
    );
  });
}

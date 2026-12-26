import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/core/constants/storage_keys.dart';
import 'package:my_campus/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:my_campus/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:my_campus/features/notices/data/models/notice_model.dart';
import 'package:my_campus/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:my_campus/features/notices/domain/usecases/get_notices_usecase.dart';
import 'package:my_campus/features/notices/domain/usecases/mark_notice_read_usecase.dart';
import 'package:my_campus/features/notices/presentation/cubit/notices_cubit.dart';
import 'package:my_campus/features/notices/presentation/cubit/notices_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNoticesRemoteDataSource implements NoticesRemoteDataSource {
  final List<NoticeModel> notices;
  _FakeNoticesRemoteDataSource(this.notices);

  @override
  Future<List<NoticeModel>> getNotices() async => notices;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<NoticeModel> sampleNotices;
  late NoticesLocalDataSourceImpl localDataSource;
  late NoticesRepositoryImpl repository;
  late NoticesCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    sampleNotices = const [
      NoticeModel(
        id: 'ntc_1',
        title: 'Midterm Schedule',
        summary: 'Room allocations released.',
        body: 'Arrive 20 minutes early.',
        category: 'Exams',
        publishedAt: 'Oct 12, 2026',
        sender: 'Registrar',
        isUrgent: true,
        isRead: false,
      ),
      NoticeModel(
        id: 'ntc_2',
        title: 'Library Hours',
        summary: 'Extended hours during exams.',
        body: 'Open until 11 PM.',
        category: 'Academic',
        publishedAt: 'Oct 10, 2026',
        sender: 'Library',
        isRead: true,
      ),
    ];

    localDataSource = NoticesLocalDataSourceImpl(sharedPreferences: prefs);
    repository = NoticesRepositoryImpl(
      remoteDataSource: _FakeNoticesRemoteDataSource(sampleNotices),
      localDataSource: localDataSource,
    );
    cubit = NoticesCubit(
      getNoticesUseCase: GetNoticesUseCase(repository: repository),
      markNoticeReadUseCase: MarkNoticeReadUseCase(repository: repository),
    );
  });

  tearDown(() => cubit.close());

  test('NoticeModel JSON serialization round-trip', () {
    final json = sampleNotices.first.toJson();
    final parsed = NoticeModel.fromJson(json);

    expect(parsed.id, 'ntc_1');
    expect(parsed.category, 'Exams');
    expect(parsed.isUrgent, isTrue);
    expect(parsed.isRead, isFalse);
  });

  test('NoticesRepositoryImpl merges persisted read IDs', () async {
    await localDataSource.markNoticeRead('ntc_1');
    final result = await repository.getNotices();

    expect(result.isRight(), isTrue);
    result.fold(
      (_) => fail('Expected Right'),
      (notices) {
        expect(notices.first.isRead, isTrue);
        expect(notices.last.isRead, isTrue);
      },
    );
  });

  test('NoticesCubit loads, filters by category, and marks notice read',
      () async {
    await cubit.loadNotices();
    expect(cubit.state, isA<NoticesLoaded>());

    var loaded = cubit.state as NoticesLoaded;
    expect(loaded.unreadCount, 1);
    expect(loaded.categories, ['All', 'Exams', 'Academic']);

    cubit.selectCategory('Exams');
    loaded = cubit.state as NoticesLoaded;
    expect(loaded.filteredNotices.length, 1);
    expect(loaded.filteredNotices.first.id, 'ntc_1');

    await cubit.markAsRead('ntc_1');
    loaded = cubit.state as NoticesLoaded;
    expect(loaded.unreadCount, 0);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList(StorageKeys.readNoticeIds), contains('ntc_1'));
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/core/constants/storage_keys.dart';
import 'package:my_campus/features/messaging/data/datasources/messaging_local_data_source.dart';
import 'package:my_campus/features/messaging/data/datasources/messaging_remote_data_source.dart';
import 'package:my_campus/features/messaging/data/models/messaging_models.dart';
import 'package:my_campus/features/messaging/data/repositories/messaging_repository_impl.dart';
import 'package:my_campus/features/messaging/domain/usecases/get_channels_usecase.dart';
import 'package:my_campus/features/messaging/domain/usecases/mark_channel_read_usecase.dart';
import 'package:my_campus/features/messaging/domain/usecases/send_message_usecase.dart';
import 'package:my_campus/features/messaging/presentation/cubit/messaging_cubit.dart';
import 'package:my_campus/features/messaging/presentation/cubit/messaging_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeMessagingRemoteDataSource implements MessagingRemoteDataSource {
  final List<MessageChannelModel> channels;
  _FakeMessagingRemoteDataSource(this.channels);

  @override
  Future<List<MessageChannelModel>> getChannels() async => channels;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<MessageChannelModel> sampleChannels;
  late MessagingLocalDataSourceImpl localDataSource;
  late MessagingRepositoryImpl repository;
  late MessagingCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    sampleChannels = const [
      MessageChannelModel(
        id: 'ch_1',
        name: 'CS301 • Computer Networks',
        subtitle: 'Dr. Alan Vance',
        category: 'Courses',
        isOnline: true,
        unreadCount: 2,
        lastMessageTime: '10:14 AM',
        messages: [
          ChatMessageModel(
            id: 'm1',
            sender: 'Dr. Alan Vance',
            text: 'Slides uploaded.',
            timestamp: '10:14 AM',
            isMe: false,
          ),
        ],
      ),
      MessageChannelModel(
        id: 'ch_2',
        name: 'AI Hackathon Team',
        subtitle: '4 members',
        category: 'Groups',
        unreadCount: 1,
        lastMessageTime: 'Yesterday',
        messages: [],
      ),
    ];

    localDataSource = MessagingLocalDataSourceImpl(sharedPreferences: prefs);
    repository = MessagingRepositoryImpl(
      remoteDataSource: _FakeMessagingRemoteDataSource(sampleChannels),
      localDataSource: localDataSource,
    );
    cubit = MessagingCubit(
      getChannelsUseCase: GetChannelsUseCase(repository: repository),
      sendMessageUseCase: SendMessageUseCase(repository: repository),
      markChannelReadUseCase: MarkChannelReadUseCase(repository: repository),
    );
  });

  tearDown(() => cubit.close());

  test('MessagingCubit loads, filters, marks read, and sends persisted message',
      () async {
    await cubit.loadChannels();
    expect(cubit.state, isA<MessagingLoaded>());

    var loaded = cubit.state as MessagingLoaded;
    expect(loaded.totalUnread, 3);
    expect(loaded.categories, ['All', 'Courses', 'Groups']);

    cubit.selectCategory('Courses');
    loaded = cubit.state as MessagingLoaded;
    expect(loaded.filteredChannels.length, 1);

    await cubit.markChannelRead('ch_1');
    loaded = cubit.state as MessagingLoaded;
    expect(loaded.totalUnread, 1);

    final ok = await cubit.sendMessage(
      channelId: 'ch_1',
      text: 'Thanks professor!',
    );
    expect(ok, isTrue);

    loaded = cubit.state as MessagingLoaded;
    final ch1 = loaded.allChannels.firstWhere((c) => c.id == 'ch_1');
    expect(ch1.messages.length, 2);
    expect(ch1.messages.last.text, 'Thanks professor!');
    expect(ch1.messages.last.isMe, isTrue);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(StorageKeys.messagingSentMessages), isNotNull);
  });

  test('MessagingRepositoryImpl rejects empty message', () async {
    final result = await repository.sendMessage(channelId: 'ch_1', text: '   ');
    expect(result.isLeft(), isTrue);
  });
}

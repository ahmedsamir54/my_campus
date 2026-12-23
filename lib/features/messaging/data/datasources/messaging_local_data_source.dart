import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/error/exceptions.dart';
import '../models/messaging_models.dart';

abstract class MessagingLocalDataSource {
  Future<Map<String, List<ChatMessageModel>>> getSentMessagesByChannel();
  Future<void> saveSentMessage({
    required String channelId,
    required ChatMessageModel message,
  });
  Future<Set<String>> getReadChannelIds();
  Future<void> markChannelRead(String channelId);
}

class MessagingLocalDataSourceImpl implements MessagingLocalDataSource {
  final SharedPreferences sharedPreferences;

  MessagingLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Map<String, List<ChatMessageModel>>> getSentMessagesByChannel() async {
    try {
      final raw =
          sharedPreferences.getString(StorageKeys.messagingSentMessages);
      if (raw == null || raw.isEmpty) return {};

      final decoded = json.decode(raw) as Map<String, dynamic>;
      return decoded.map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>)
              .map((m) => ChatMessageModel.fromJson(m as Map<String, dynamic>))
              .toList(),
        ),
      );
    } catch (e) {
      throw CacheException(
        message: 'Failed to read sent messages: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> saveSentMessage({
    required String channelId,
    required ChatMessageModel message,
  }) async {
    try {
      final current = await getSentMessagesByChannel();
      final channelMessages = [...?current[channelId], message];
      current[channelId] = channelMessages;

      final encoded = json.encode(
        current.map(
          (key, value) => MapEntry(
            key,
            value.map((m) => m.toJson()).toList(),
          ),
        ),
      );
      await sharedPreferences.setString(
        StorageKeys.messagingSentMessages,
        encoded,
      );
    } catch (e) {
      throw CacheException(
        message: 'Failed to save message: ${e.toString()}',
      );
    }
  }

  @override
  Future<Set<String>> getReadChannelIds() async {
    try {
      return sharedPreferences
              .getStringList(StorageKeys.messagingReadChannelIds)
              ?.toSet() ??
          <String>{};
    } catch (e) {
      throw CacheException(
        message: 'Failed to read channel statuses: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> markChannelRead(String channelId) async {
    try {
      final current = await getReadChannelIds();
      current.add(channelId);
      await sharedPreferences.setStringList(
        StorageKeys.messagingReadChannelIds,
        current.toList(),
      );
    } catch (e) {
      throw CacheException(
        message: 'Failed to mark channel read: ${e.toString()}',
      );
    }
  }
}

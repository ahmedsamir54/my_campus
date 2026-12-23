import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/error/exceptions.dart';

abstract class EventsLocalDataSource {
  Future<Set<String>> getRegisteredEventIds();
  Future<void> setEventRegistered({
    required String eventId,
    required bool isRegistered,
  });
}

class EventsLocalDataSourceImpl implements EventsLocalDataSource {
  final SharedPreferences sharedPreferences;

  EventsLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Set<String>> getRegisteredEventIds() async {
    try {
      return sharedPreferences
              .getStringList(StorageKeys.registeredEventIds)
              ?.toSet() ??
          <String>{};
    } catch (e) {
      throw CacheException(
        message: 'Failed to read event registrations: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> setEventRegistered({
    required String eventId,
    required bool isRegistered,
  }) async {
    try {
      final current = await getRegisteredEventIds();
      if (isRegistered) {
        current.add(eventId);
      } else {
        current.remove(eventId);
      }
      await sharedPreferences.setStringList(
        StorageKeys.registeredEventIds,
        current.toList(),
      );
    } catch (e) {
      throw CacheException(
        message: 'Failed to save event registration: ${e.toString()}',
      );
    }
  }
}

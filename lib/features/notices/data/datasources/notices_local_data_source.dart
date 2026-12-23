import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/error/exceptions.dart';

abstract class NoticesLocalDataSource {
  Future<Set<String>> getReadNoticeIds();
  Future<void> markNoticeRead(String noticeId);
}

class NoticesLocalDataSourceImpl implements NoticesLocalDataSource {
  final SharedPreferences sharedPreferences;

  NoticesLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Set<String>> getReadNoticeIds() async {
    try {
      final ids = sharedPreferences.getStringList(StorageKeys.readNoticeIds);
      return ids?.toSet() ?? <String>{};
    } catch (e) {
      throw CacheException(
        message: 'Failed to read notice status: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> markNoticeRead(String noticeId) async {
    try {
      final current = await getReadNoticeIds();
      current.add(noticeId);
      await sharedPreferences.setStringList(
        StorageKeys.readNoticeIds,
        current.toList(),
      );
    } catch (e) {
      throw CacheException(
        message: 'Failed to persist read notice: ${e.toString()}',
      );
    }
  }
}

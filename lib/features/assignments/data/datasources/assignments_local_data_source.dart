import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/error/exceptions.dart';

abstract class AssignmentsLocalDataSource {
  Future<Set<String>> getSubmittedAssignmentIds();
  Future<void> markAssignmentSubmitted(String assignmentId);
}

class AssignmentsLocalDataSourceImpl implements AssignmentsLocalDataSource {
  final SharedPreferences sharedPreferences;

  AssignmentsLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Set<String>> getSubmittedAssignmentIds() async {
    try {
      return sharedPreferences
              .getStringList(StorageKeys.submittedAssignmentIds)
              ?.toSet() ??
          <String>{};
    } catch (e) {
      throw CacheException(
        message: 'Failed to read submitted assignments: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> markAssignmentSubmitted(String assignmentId) async {
    try {
      final current = await getSubmittedAssignmentIds();
      current.add(assignmentId);
      await sharedPreferences.setStringList(
        StorageKeys.submittedAssignmentIds,
        current.toList(),
      );
    } catch (e) {
      throw CacheException(
        message: 'Failed to save submission: ${e.toString()}',
      );
    }
  }
}

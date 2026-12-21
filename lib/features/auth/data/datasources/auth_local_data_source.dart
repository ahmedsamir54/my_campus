import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/error/exceptions.dart';
import '../models/auth_user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheAuthSession({
    required AuthUserModel user,
    required bool rememberMe,
  });
  Future<String?> getCachedToken();
  Future<AuthUserModel?> getCachedUser();
  Future<bool> isRemembered();
  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheAuthSession({
    required AuthUserModel user,
    required bool rememberMe,
  }) async {
    try {
      await sharedPreferences.setString(
        StorageKeys.authSessionToken,
        user.token,
      );
      await sharedPreferences.setString(
        StorageKeys.authUserJson,
        json.encode(user.toJson()),
      );
      await sharedPreferences.setBool(StorageKeys.authRememberMe, rememberMe);
    } catch (e) {
      throw CacheException(
        message: 'Failed to cache authentication session: ${e.toString()}',
      );
    }
  }

  @override
  Future<String?> getCachedToken() async {
    try {
      return sharedPreferences.getString(StorageKeys.authSessionToken);
    } catch (e) {
      throw CacheException(
        message: 'Failed to read cached token: ${e.toString()}',
      );
    }
  }

  @override
  Future<AuthUserModel?> getCachedUser() async {
    try {
      final jsonString = sharedPreferences.getString(StorageKeys.authUserJson);
      if (jsonString != null && jsonString.isNotEmpty) {
        final Map<String, dynamic> jsonMap =
            json.decode(jsonString) as Map<String, dynamic>;
        return AuthUserModel.fromJson(jsonMap);
      }
      return null;
    } catch (e) {
      throw CacheException(
        message: 'Failed to read cached user: ${e.toString()}',
      );
    }
  }

  @override
  Future<bool> isRemembered() async {
    return sharedPreferences.getBool(StorageKeys.authRememberMe) ?? true;
  }

  @override
  Future<void> clearSession() async {
    try {
      await sharedPreferences.remove(StorageKeys.authSessionToken);
      await sharedPreferences.remove(StorageKeys.authUserJson);
    } catch (e) {
      throw CacheException(
        message: 'Failed to clear session: ${e.toString()}',
      );
    }
  }
}

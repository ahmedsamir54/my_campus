import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/storage_keys.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences sharedPreferences;

  ThemeCubit({required this.sharedPreferences}) : super(ThemeMode.light) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = sharedPreferences.getBool(StorageKeys.userThemeMode);
    if (isDark != null) {
      emit(isDark ? ThemeMode.dark : ThemeMode.light);
    }
  }

  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await sharedPreferences.setBool(
      StorageKeys.userThemeMode,
      newMode == ThemeMode.dark,
    );
    emit(newMode);
  }

  Future<void> setTheme(ThemeMode mode) async {
    await sharedPreferences.setBool(
      StorageKeys.userThemeMode,
      mode == ThemeMode.dark,
    );
    emit(mode);
  }
}

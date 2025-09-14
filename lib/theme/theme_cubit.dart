import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.system) {
    _loadTheme();
  }

  /// Toggle between light and dark theme
  void toggle() {
    final nextMode =
        state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    emit(nextMode);
    _saveTheme(nextMode);
  }

  /// Load theme from SharedPreferences
  Future<void> _loadTheme() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final isDark = sp.getBool('isDark') ?? false;
      emit(isDark ? ThemeMode.dark : ThemeMode.light);
    } catch (e) {
      // Optional: handle error (e.g., log it)
      emit(ThemeMode.system);
    }
  }

  /// Save theme to SharedPreferences
  Future<void> _saveTheme(ThemeMode mode) async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.setBool('isDark', mode == ThemeMode.dark);
    } catch (e) {
      // Optional: handle error (e.g., log it)
    }
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final preferences = await SharedPreferences.getInstance();

    final isDark = preferences.getBool('isDarkMode') ?? false;

    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> toggleTheme(bool isDark) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setBool('isDarkMode', isDark);

    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}


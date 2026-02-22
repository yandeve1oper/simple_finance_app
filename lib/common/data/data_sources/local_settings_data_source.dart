import 'package:flutter/material.dart';

abstract interface class LocalSettingsDataSource {
  ThemeMode getThemeMode();
  Future<void> setThemeMode(ThemeMode mode);
}

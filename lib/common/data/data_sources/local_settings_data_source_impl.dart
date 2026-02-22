import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:simple_finance_tracker/common/data/data_sources/local_settings_data_source.dart';

final class LocalSettingsDataSourceImpl implements LocalSettingsDataSource {
  final SharedPreferences _prefs;

  static const _themeModeKey = 'theme_mode';

  const LocalSettingsDataSourceImpl({required SharedPreferences prefs})
      : _prefs = prefs;

  @override
  ThemeMode getThemeMode() {
    final value = _prefs.getString(_themeModeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeModeKey, mode.name);
  }
}

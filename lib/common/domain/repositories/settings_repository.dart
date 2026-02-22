import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/common/domain/result.dart';

abstract interface class SettingsRepository {
  Result<ThemeMode> getThemeMode();
  Future<Result<void>> setThemeMode(ThemeMode mode);
}

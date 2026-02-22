import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/common/domain/repositories/settings_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

class SetThemeModeUseCase {
  final SettingsRepository _repository;

  SetThemeModeUseCase({required SettingsRepository repository})
      : _repository = repository;

  Future<Result<void>> call(ThemeMode mode) {
    return _repository.setThemeMode(mode);
  }
}

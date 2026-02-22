import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/common/domain/repositories/settings_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

class GetThemeModeUseCase {
  final SettingsRepository _repository;

  GetThemeModeUseCase({required SettingsRepository repository})
      : _repository = repository;

  Result<ThemeMode> call() {
    return _repository.getThemeMode();
  }
}

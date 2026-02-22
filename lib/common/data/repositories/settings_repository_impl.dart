import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/common/data/data_sources/local_settings_data_source.dart';
import 'package:simple_finance_tracker/common/domain/repositories/settings_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

final class SettingsRepositoryImpl implements SettingsRepository {
  final LocalSettingsDataSource _localDataSource;

  const SettingsRepositoryImpl({
    required LocalSettingsDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Result<ThemeMode> getThemeMode() {
    try {
      final mode = _localDataSource.getThemeMode();
      return Result(data: mode);
    } catch (e) {
      return Result(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<void>> setThemeMode(ThemeMode mode) async {
    try {
      await _localDataSource.setThemeMode(mode);
      return const Result(data: null);
    } catch (e) {
      return Result(errorMessage: e.toString());
    }
  }
}

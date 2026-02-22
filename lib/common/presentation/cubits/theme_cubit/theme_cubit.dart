import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/common/domain/use_cases/get_theme_mode_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/set_theme_mode_use_case.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final GetThemeModeUseCase _getThemeModeUseCase;
  final SetThemeModeUseCase _setThemeModeUseCase;

  ThemeCubit({
    required GetThemeModeUseCase getThemeModeUseCase,
    required SetThemeModeUseCase setThemeModeUseCase,
  })  : _getThemeModeUseCase = getThemeModeUseCase,
        _setThemeModeUseCase = setThemeModeUseCase,
        super(ThemeMode.system) {
    _init();
  }

  void _init() {
    final result = _getThemeModeUseCase();
    if (result.ok) {
      emit(result.data!);
    }
  }

  Future<void> toggleTheme() async {
    final newMode =
        state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await _setThemeModeUseCase(newMode);
    emit(newMode);
  }
}

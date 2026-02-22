import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:simple_finance_tracker/common/domain/result.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/get_theme_mode_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/set_theme_mode_use_case.dart';
import 'package:simple_finance_tracker/common/presentation/cubits/theme_cubit/theme_cubit.dart';

class _MockGetThemeModeUseCase extends Mock implements GetThemeModeUseCase {}

class _MockSetThemeModeUseCase extends Mock implements SetThemeModeUseCase {}

void main() {
  late _MockGetThemeModeUseCase getThemeMode;
  late _MockSetThemeModeUseCase setThemeMode;

  setUp(() {
    getThemeMode = _MockGetThemeModeUseCase();
    setThemeMode = _MockSetThemeModeUseCase();
  });

  ThemeCubit buildCubit() => ThemeCubit(
        getThemeModeUseCase: getThemeMode,
        setThemeModeUseCase: setThemeMode,
      );

  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
  });

  group('ThemeCubit', () {
    test('emits saved theme on init', () {
      when(() => getThemeMode())
          .thenReturn(const Result(data: ThemeMode.dark));

      final cubit = buildCubit();

      expect(cubit.state, ThemeMode.dark);
      cubit.close();
    });

    test('stays system when getThemeMode fails', () {
      when(() => getThemeMode())
          .thenReturn(const Result(errorMessage: 'not found'));

      final cubit = buildCubit();

      expect(cubit.state, ThemeMode.system);
      cubit.close();
    });

    test('toggleTheme switches dark to light', () async {
      when(() => getThemeMode())
          .thenReturn(const Result(data: ThemeMode.dark));
      when(() => setThemeMode(any()))
          .thenAnswer((_) async => const Result());

      final cubit = buildCubit();

      final future = expectLater(cubit.stream, emits(ThemeMode.light));
      await cubit.toggleTheme();
      await future;
      await cubit.close();
    });

    test('toggleTheme switches light to dark', () async {
      when(() => getThemeMode())
          .thenReturn(const Result(data: ThemeMode.light));
      when(() => setThemeMode(any()))
          .thenAnswer((_) async => const Result());

      final cubit = buildCubit();

      final future = expectLater(cubit.stream, emits(ThemeMode.dark));
      await cubit.toggleTheme();
      await future;
      await cubit.close();
    });

    test('toggleTheme calls setThemeModeUseCase', () async {
      when(() => getThemeMode())
          .thenReturn(const Result(data: ThemeMode.dark));
      when(() => setThemeMode(any()))
          .thenAnswer((_) async => const Result());

      final cubit = buildCubit();
      await cubit.toggleTheme();

      verify(() => setThemeMode(ThemeMode.light)).called(1);
      await cubit.close();
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/common/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:simple_finance_tracker/core/dependencies.dart';
import 'package:simple_finance_tracker/core/router/app_router.dart';
import 'package:simple_finance_tracker/core/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(
        getThemeModeUseCase: injector(),
        setThemeModeUseCase: injector(),
      ),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: 'Finance Tracker',
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeMode,
            routerConfig: appRouter,
            // TODO: add FormBuilderLocalizations.delegate to localizationsDelegates
            // when localization is needed for form validation error messages
          );
        },
      ),
    );
  }
}

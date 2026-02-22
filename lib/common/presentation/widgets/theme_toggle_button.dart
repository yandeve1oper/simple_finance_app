import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/common/presentation/cubits/theme_cubit/theme_cubit.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.brightnessOf(context) == Brightness.dark;
    final icon = isDark ? Icons.light_mode : Icons.dark_mode;

    return IconButton(
      icon: Icon(icon),
      onPressed: context.read<ThemeCubit>().toggleTheme,
    );
  }
}

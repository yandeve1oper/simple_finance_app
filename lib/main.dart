import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/app.dart';
import 'package:simple_finance_tracker/core/dependencies.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Dependencies.init();
  runApp(const App());
}

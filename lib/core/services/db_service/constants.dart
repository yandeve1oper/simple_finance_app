const hiveDbVersion = 1;

abstract class HiveBoxes {
  static const dbVersion = 'dbVersion';
  static const transactions = 'transactions';

  static List<String> get allBoxesExceptDbVersion => [transactions];
}

abstract class HiveKeys {
  static const dbVersion = 'dbVersion';
}

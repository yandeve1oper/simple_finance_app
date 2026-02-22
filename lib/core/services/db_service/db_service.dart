import 'package:hive_ce_flutter/hive_flutter.dart';

import 'package:simple_finance_tracker/common/data/models/hive/hive_registrar.g.dart';
import 'package:simple_finance_tracker/core/services/db_service/constants.dart';

final class DBService {
  const DBService._();

  static Future<DBService> init() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
    await _checkHiveDBVersion();
    return const DBService._();
  }

  // --- Box management ---

  static Future<Box<T>> openBox<T>(String name) async {
    final isOpen = Hive.isBoxOpen(name);
    return isOpen ? Hive.box<T>(name) : await Hive.openBox<T>(name);
  }

  // --- CRUD ---

  Future<void> put<T>(String boxName, String key, T data) async {
    final box = await openBox<T>(boxName);
    await box.put(key, data);
  }

  Future<T?> get<T>(String boxName, String key) async {
    final box = await openBox<T>(boxName);
    return box.get(key);
  }

  Future<List<T>> getAll<T>(String boxName) async {
    final box = await openBox<T>(boxName);
    return box.values.toList();
  }

  Future<void> delete<T>(String boxName, String key) async {
    final box = await openBox<T>(boxName);
    await box.delete(key);
  }

  Future<bool> containsKey<T>(String boxName, String key) async {
    final box = await openBox<T>(boxName);
    return box.containsKey(key);
  }

  // --- DB versioning ---

  static Future<void> _checkHiveDBVersion() async {
    final bool exists = await Hive.boxExists(HiveBoxes.dbVersion);
    if (!exists) {
      await _deleteAllBoxes();
    }
    await _compareDBVersions();
  }

  static Future<void> _compareDBVersions() async {
    final box = await openBox<int>(HiveBoxes.dbVersion);
    final prevVersion = box.get(HiveKeys.dbVersion);
    if (prevVersion != hiveDbVersion) {
      await _deleteAllBoxes();
    }
    await box.put(HiveKeys.dbVersion, hiveDbVersion);
  }

  static Future<void> _deleteAllBoxes() async {
    for (final box in HiveBoxes.allBoxesExceptDbVersion) {
      await Hive.deleteBoxFromDisk(box);
    }
  }
}

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:simple_finance_tracker/common/data/data_sources/local_settings_data_source.dart';
import 'package:simple_finance_tracker/common/data/data_sources/local_settings_data_source_impl.dart';
import 'package:simple_finance_tracker/common/data/data_sources/local_transaction_data_source.dart';
import 'package:simple_finance_tracker/common/data/data_sources/local_transaction_data_source_impl.dart';
import 'package:simple_finance_tracker/common/data/repositories/settings_repository_impl.dart';
import 'package:simple_finance_tracker/common/data/repositories/transaction_repository_impl.dart';
import 'package:simple_finance_tracker/common/domain/repositories/settings_repository.dart';
import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/add_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/delete_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/get_theme_mode_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/load_transactions_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/set_theme_mode_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/update_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/watch_transactions_use_case.dart';
import 'package:simple_finance_tracker/core/services/db_service/db_service.dart';
import 'package:simple_finance_tracker/features/statistics/domain/use_cases/watch_statistics_use_case.dart';

final injector = GetIt.instance;

class Dependencies {
  static Future<void> init() async {
    _initServices();
    _initDataSources();
    _initRepositories();
    _initUseCases();
    await injector.allReady();
  }

  static void _initServices() {
    injector.registerSingletonAsync(DBService.init);
  }

  static void _initDataSources() {
    injector
      ..registerLazySingleton<LocalTransactionDataSource>(
        () => LocalTransactionDataSourceImpl(dbService: injector()),
      )
      ..registerSingletonAsync<LocalSettingsDataSource>(() async {
        final prefs = await SharedPreferences.getInstance();
        return LocalSettingsDataSourceImpl(prefs: prefs);
      });
  }

  static void _initRepositories() {
    injector
      ..registerLazySingleton<TransactionRepository>(
        () => TransactionRepositoryImpl(localDataSource: injector()),
      )
      ..registerLazySingleton<SettingsRepository>(
        () => SettingsRepositoryImpl(localDataSource: injector()),
      );
  }

  static void _initUseCases() {
    injector
      ..registerLazySingleton(
        () => LoadTransactionsUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => WatchTransactionsUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => AddTransactionUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => UpdateTransactionUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => DeleteTransactionUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => GetThemeModeUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => SetThemeModeUseCase(repository: injector()),
      )
      ..registerLazySingleton(
        () => WatchStatisticsUseCase(repository: injector()),
      );
  }
}

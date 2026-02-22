import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:simple_finance_tracker/core/utils/enums.dart';
import 'package:simple_finance_tracker/features/statistics/domain/entities/statistics_data.dart';
import 'package:simple_finance_tracker/features/statistics/domain/use_cases/watch_statistics_use_case.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/cubits/statistics_cubit/statistics_cubit.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/cubits/statistics_cubit/statistics_state.dart';

class _MockWatchStatisticsUseCase extends Mock
    implements WatchStatisticsUseCase {}

const _data = StatisticsData(
  expenseByCategory: {TransactionCategory.food: 50},
  incomeByCategory: {TransactionCategory.salary: 200},
  totalIncome: 200,
  totalExpense: 50,
);

void main() {
  late _MockWatchStatisticsUseCase watchStatistics;
  late StreamController<StatisticsData> streamController;

  setUp(() {
    watchStatistics = _MockWatchStatisticsUseCase();
    streamController = StreamController<StatisticsData>.broadcast();

    when(() => watchStatistics()).thenAnswer((_) => streamController.stream);
  });

  tearDown(() => streamController.close());

  StatisticsCubit buildCubit() => StatisticsCubit(
        watchStatisticsUseCase: watchStatistics,
      );

  group('StatisticsCubit', () {
    test('subscribes to stream on init', () {
      final cubit = buildCubit();

      verify(() => watchStatistics()).called(1);
      cubit.close();
    });

    test('emits loaded state when stream emits data', () async {
      final cubit = buildCubit();

      final future = expectLater(
        cubit.stream,
        emits(
          isA<StatisticsState>()
              .having((s) => s.status, 'status', StatisticsStatus.loaded)
              .having((s) => s.totalIncome, 'totalIncome', 200)
              .having((s) => s.totalExpense, 'totalExpense', 50)
              .having((s) => s.expenseByCategory, 'expenseByCategory',
                  {TransactionCategory.food: 50}),
        ),
      );

      streamController.add(_data);
      await future;
      await cubit.close();
    });

    test('updates when stream emits new data', () async {
      final cubit = buildCubit();

      final future = expectLater(
        cubit.stream,
        emitsInOrder([
          isA<StatisticsState>()
              .having((s) => s.totalIncome, 'totalIncome', 200),
          isA<StatisticsState>()
              .having((s) => s.totalIncome, 'totalIncome', 500),
        ]),
      );

      streamController.add(_data);
      streamController.add(const StatisticsData(
        totalIncome: 500,
        totalExpense: 100,
      ));

      await future;
      await cubit.close();
    });

    test('cancels subscription on close', () async {
      final cubit = buildCubit();
      await cubit.close();

      expect(streamController.hasListener, isFalse);
    });
  });
}

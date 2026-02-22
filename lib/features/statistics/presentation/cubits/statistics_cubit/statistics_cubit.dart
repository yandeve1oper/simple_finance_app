import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/features/statistics/domain/entities/statistics_data.dart';
import 'package:simple_finance_tracker/features/statistics/domain/use_cases/watch_statistics_use_case.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/cubits/statistics_cubit/statistics_state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final WatchStatisticsUseCase _watchStatisticsUseCase;

  StreamSubscription<StatisticsData>? _subscription;

  StatisticsCubit({required WatchStatisticsUseCase watchStatisticsUseCase})
      : _watchStatisticsUseCase = watchStatisticsUseCase,
        super(const StatisticsState()) {
    _init();
  }

  void _init() {
    _subscription = _watchStatisticsUseCase().listen((data) {
      emit(state.copyWith(
        expenseByCategory: data.expenseByCategory,
        incomeByCategory: data.incomeByCategory,
        totalIncome: data.totalIncome,
        totalExpense: data.totalExpense,
        status: StatisticsStatus.loaded,
      ));
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}

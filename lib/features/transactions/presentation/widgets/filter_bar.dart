import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/core/utils/enums.dart';

class FilterBar extends StatelessWidget {
  final TransactionType? typeFilter;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final ValueChanged<TransactionType?> onTypeFilterChanged;
  final void Function(DateTime?, DateTime?) onDateRangeChanged;

  const FilterBar({
    super.key,
    required this.typeFilter,
    required this.dateFrom,
    required this.dateTo,
    required this.onTypeFilterChanged,
    required this.onDateRangeChanged,
  });

  bool get _hasDateFilter => dateFrom != null || dateTo != null;

  Future<void> _pickDateRange(BuildContext context) async {
    final now = DateTime.now();
    final initialRange = dateFrom != null && dateTo != null
        ? DateTimeRange(start: dateFrom!, end: dateTo!)
        : null;

    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: now,
      initialDateRange: initialRange,
    );

    if (result != null) {
      onDateRangeChanged(result.start, result.end);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateIconColor = _hasDateFilter
        ? Theme.of(context).colorScheme.primary
        : null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: SegmentedButton<TransactionType?>(
              segments: const [
                ButtonSegment(value: null, label: Text('All')),
                ButtonSegment(
                  value: TransactionType.income,
                  label: Text('Income'),
                ),
                ButtonSegment(
                  value: TransactionType.expense,
                  label: Text('Expense'),
                ),
              ],
              selected: {typeFilter},
              onSelectionChanged: (selected) {
                onTypeFilterChanged(selected.first);
              },
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.date_range, color: dateIconColor),
            onPressed: () => _pickDateRange(context),
          ),
          if (_hasDateFilter)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () => onDateRangeChanged(null, null),
            ),
        ],
      ),
    );
  }
}

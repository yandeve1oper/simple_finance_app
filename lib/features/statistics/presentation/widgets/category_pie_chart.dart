import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:simple_finance_tracker/core/theme/app_colors.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';

class CategoryPieChart extends StatelessWidget {
  final String title;
  final Map<TransactionCategory, double> data;

  const CategoryPieChart({
    super.key,
    required this.title,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries = data.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = entries.fold(0.0, (sum, e) => sum + e.value);

    return Column(
      children: [
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: _buildSections(entries, total),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _Legend(entries: entries, total: total),
      ],
    );
  }

  List<PieChartSectionData> _buildSections(
    List<MapEntry<TransactionCategory, double>> entries,
    double total,
  ) {
    return entries.asMap().entries.map((e) {
      final index = e.key;
      final entry = e.value;
      final percentage = (entry.value / total * 100);
      final color = AppColors.chartPalette[index % AppColors.chartPalette.length];

      return PieChartSectionData(
        value: entry.value,
        title: '${percentage.toStringAsFixed(0)}%',
        color: color,
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }
}

class _Legend extends StatelessWidget {
  final List<MapEntry<TransactionCategory, double>> entries;
  final double total;

  const _Legend({required this.entries, required this.total});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: entries.asMap().entries.map((e) {
        final index = e.key;
        final entry = e.value;
        final color = AppColors.chartPalette[index % AppColors.chartPalette.length];

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 4),
            Text(
              '${entry.key.label} (\$${entry.value.toStringAsFixed(0)})',
              style: theme.textTheme.bodySmall,
            ),
          ],
        );
      }).toList(),
    );
  }
}

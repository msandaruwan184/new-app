import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/admin_dashboard_controller.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(adminDashboardProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sales Dashboard')),
      body: summaryAsync.when(
        data: (summary) {
          final categoryEntries = summary.categorySales.entries.toList();
          final timeEntries = summary.salesOverTime.entries.toList()..sort(
              (a, b) => a.key.compareTo(b.key),
            );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Sales',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        '\$${summary.totalSales.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Category Sales',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              SizedBox(
                height: 240,
                child: BarChart(
                  BarChartData(
                    borderData: FlBorderData(show: false),
                    barGroups: [
                      for (var i = 0; i < categoryEntries.length; i++)
                        BarChartGroupData(
                          x: i,
                          barRods: [
                            BarChartRodData(
                              toY: categoryEntries[i].value,
                              color: const Color(0xFF2C5EFF),
                              width: 16,
                            ),
                          ],
                        ),
                    ],
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: true),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final label = categoryEntries.length > value.toInt()
                                ? categoryEntries[value.toInt()].key
                                : '';
                            return Text(label, style: const TextStyle(fontSize: 10));
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Sales Over Time',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              SizedBox(
                height: 240,
                child: LineChart(
                  LineChartData(
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        color: const Color(0xFF22C55E),
                        barWidth: 3,
                        spots: [
                          for (var i = 0; i < timeEntries.length; i++)
                            FlSpot(i.toDouble(), timeEntries[i].value),
                        ],
                      ),
                    ],
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: true),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            if (value.toInt() >= timeEntries.length) {
                              return const SizedBox.shrink();
                            }
                            final date = timeEntries[value.toInt()].key;
                            return Text('${date.month}/${date.day}',
                                style: const TextStyle(fontSize: 10));
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const LoadingView(message: 'Loading dashboard...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}

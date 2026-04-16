import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/extensions/format_extensions.dart';
import '../../domain/entities/report_summary_entity.dart';
import '../controllers/reports_controller.dart';

class ReportsScreen extends GetView<ReportsController> {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.reports)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final ReportSummaryEntity? summary = controller.summary.value;
        if (summary == null) {
          return const Center(child: Text('No report data'));
        }

        return ListView(
          padding: const EdgeInsets.all(AppConstants.spacing16),
          physics: const AlwaysScrollableScrollPhysics(),
          children: <Widget>[
            Text(
              AppStrings.monthlyRevenue,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppConstants.spacing12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacing16),
                child: SizedBox(
                  height: 240,
                  child: BarChart(
                    BarChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        getDrawingHorizontalLine: (_) =>
                            FlLine(color: AppColors.divider, strokeWidth: 1),
                      ),
                      borderData: FlBorderData(show: false),
                      barTouchData: BarTouchData(
                        enabled: true,
                        touchTooltipData: BarTouchTooltipData(
                          getTooltipItem: (group, groupIndex, rod, rodIndex) {
                            final String month =
                                summary.monthlyRevenue[groupIndex].monthLabel;
                            return BarTooltipItem(
                              '$month\n₹${rod.toY.toStringAsFixed(0)}',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            );
                          },
                        ),
                      ),
                      titlesData: FlTitlesData(
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 28,
                            getTitlesWidget: (double value, TitleMeta meta) {
                              final int index = value.toInt();
                              if (index < 0 ||
                                  index >= summary.monthlyRevenue.length) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  summary.monthlyRevenue[index].monthLabel
                                      .split(' ')[0],
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      barGroups: List<BarChartGroupData>.generate(
                        summary.monthlyRevenue.length,
                        (int index) => BarChartGroupData(
                          x: index,
                          barRods: <BarChartRodData>[
                            BarChartRodData(
                              toY: summary.monthlyRevenue[index].revenue,
                              width: 20,
                              borderRadius: BorderRadius.circular(6),
                              gradient: const LinearGradient(
                                colors: <Color>[
                                  Color(0xFF2563EB),
                                  Color(0xFF7C3AED),
                                ],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacing16),
            Text(
              AppStrings.topClients,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppConstants.spacing8),
            ...summary.topClients.map(
              (TopClientEntity client) => Card(
                child: ListTile(
                  title: Text(client.clientName),
                  trailing: Text(
                    client.totalBilled.toCurrency(controller.currency.value),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacing16),
            Card(
              child: ListTile(
                title: const Text(AppStrings.outstandingAmount),
                trailing: Text(
                  summary.outstandingAmount.toCurrency(
                    controller.currency.value,
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

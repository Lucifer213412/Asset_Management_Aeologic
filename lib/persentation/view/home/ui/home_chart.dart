import 'package:assest_managment/persentation/view_model/home_contoller/home_contoller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomeChart extends GetView<HomeController> {
  const HomeChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final data = controller.chartData;
      final maxY = data.map((e) => e.quantity).reduce((a, b) => a > b ? a : b) + 10;

      final barColors = [
        Colors.indigo,
        Colors.teal,
        Colors.deepPurple,
        Colors.orange,
        Colors.blue, // Add more if you have more categories
      ];

      return Container(
        height: 300,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: maxY.toDouble(),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) => Text(
                    value.toInt().toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 36,
                  getTitlesWidget: (value, meta) {
                    int index = value.toInt();
                    if (index < 0 || index >= data.length) return const SizedBox.shrink();
                    return Text(
                      data[index].category,
                      style: const TextStyle(fontSize: 12),
                    );
                  },
                ),
              ),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: const FlGridData(show: true),
            barGroups: List.generate(data.length, (index) {
              final color = barColors[index % barColors.length]; // Rotate if more items than colors
              return BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: data[index].quantity.toDouble(),
                    color: color,
                    width: 20,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(4),topRight: Radius.circular(4)),
                  ),
                ],
              );
            }),
          ),
        ),
      );
    });
  }
}

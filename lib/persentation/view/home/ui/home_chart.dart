import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/persentation/view_model/home_contoller/home_contoller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


class HomeChart extends GetView<HomeController> {
  const HomeChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return  Center(child: Helper.platformProgressWidget());
      }

      final data = controller.chartData;
      final maxY = data.map((e) => e.quantity).reduce((a, b) => a > b ? a : b) + 10;

      final barColors = [
        Colors.indigo,
        Colors.teal,
        Colors.blue,
        Colors.deepPurple,
        Colors.orange,
      ];

      return Container(
        height: Dimensions.px300.h,
        padding: EdgeInsets.all(Dimensions.px16.r),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(Dimensions.px12.r),
            // boxShadow: [
            //   BoxShadow(
            //       color: Colors.blue.shade600,
            //       spreadRadius: 0.5,
            //       blurRadius: 1
            //   )
            // ]
        ),
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: maxY.toDouble(),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, meta) => Text(
                    value.toInt().toString(),
                    style: TextStyle(fontSize: Dimensions.px12.sp),
                  ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, meta) {
                    int index = value.toInt();
                    if (index < 0 || index >= data.length) return const SizedBox.shrink();
                    return Text(
                      data[index].category,
                      style: TextStyle(fontSize: Dimensions.px12.sp),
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
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        color.withOpacity(0.9),
                        color.withOpacity(0.6),
                        color.withOpacity(0.4),
                      ],
                    ),
                    width: Dimensions.px32.w,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Dimensions.px6.r),
                      topRight: Radius.circular(Dimensions.px6.r),
                    ),
                    rodStackItems: [
                      BarChartRodStackItem(
                        0,
                        data[index].quantity.toDouble(),
                        color.withOpacity(0.15), // shadow base layer
                      ),
                    ],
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

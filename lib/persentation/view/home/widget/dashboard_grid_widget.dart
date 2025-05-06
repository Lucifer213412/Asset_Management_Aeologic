import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardGrid extends StatelessWidget {
  const DashboardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'label': 'Organization', 'icon': Icons.business, 'color': Colors.indigo, 'value': "10"},
      {'label': 'Branch', 'icon': Icons.apartment, 'color': Colors.teal, 'value': "20"},
      {'label': 'Department', 'icon': Icons.account_tree, 'color': Colors.blue, 'value': "30"},
      {'label': 'Users', 'icon': Icons.people, 'color': Colors.deepPurple, 'value': "65"},
      {'label': 'Assets', 'icon': Icons.devices, 'color': Colors.orange, 'value': "90"},
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth < 320.w ? 1 : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: Dimensions.px12.w,
        mainAxisSpacing: Dimensions.px12.h,
        childAspectRatio: 1.7,
      ),
      itemCount: items.length,
      itemBuilder: (_, index) {
        final item = items[index];
        final String label = item['label'] as String;
        final String value = item['value'] as String;
        final IconData icon = item['icon'] as IconData;
        final Color color = item['color'] as Color;

        return Material(
          color: Colors.white,
          elevation: 9,
          shadowColor: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(Dimensions.px12.r),
          child: Padding(
            padding: EdgeInsets.all(Dimensions.px12.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, color: color, size: Dimensions.px24.sp),
                    SizedBox(width: Dimensions.px8.w),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: Dimensions.px13.sp,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: Dimensions.px20.sp,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


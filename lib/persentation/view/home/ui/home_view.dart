import 'package:assest_managment/core/constants/color_constant.dart';
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/persentation/view/home/ui/home_chart.dart';
import 'package:assest_managment/persentation/view/home/widget/dashboard_grid_widget.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/home_contoller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController()); // called once during screen creation

    final HomeController controller = Get.put(HomeController());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true, // ⬅️ Add this line
        title: const Text(AppString.dashboard),
      ),

      //appBar: AppBar(title: const Text(AppString.dashboard)),
      drawer: const AppDrawer(),
        body: Obx(() {
          final controller = Get.find<HomeController>();
          return controller.isGridLoaded.value == false
              ? const Center(child: CircularProgressIndicator( color: Colors.blue,)) // ✅ Single loader
              : Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimensions.px16.r, vertical: Dimensions.px10.h),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter dropdown
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.px4.r, vertical: Dimensions.px10.h),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: Dimensions.px12.w, vertical: Dimensions.px6.h),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: controller.selectedFilterKey.value,
                          items: controller.filterMap.keys.map((String key) {
                            return DropdownMenuItem<String>(
                              value: key,
                              child: Text(key),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              controller.updateFilter(value);
                            }
                          },
                        ),
                      ),
                    ),
                  ),

                  const DashboardGrid(), // ✅ Show after grid is loaded
                  SizedBox(height: Dimensions.px20.h),

                  if (controller.isChartLoaded.value) ...[ // ✅ Conditional chart
                    Text(
                      AppString.assetOverview,
                      style: TextStyle(
                        fontSize: Dimensions.px16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                    SizedBox(height: Dimensions.px10.h),
                    const HomeChart(),
                  ]
                ],
              ),
            ),
          );
        })
    );
  }
}

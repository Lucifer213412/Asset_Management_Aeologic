import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/persentation/view/home/ui/home_chart.dart';
import 'package:assest_managment/persentation/view/home/widget/dashboard_grid_widget.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/home_contoller/home_contoller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController()); // called once during screen creation

    return Scaffold(
      appBar: AppBar(title: const Text(AppString.dashboard)),
      drawer: const AppDrawer(),
      body:  Padding(
        padding: EdgeInsets.all(Dimensions.px16.r),
        child:  SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          //    const DashboardGrid(),
              SizedBox(height: Dimensions.px20.h),
               Text(
                AppString.assetOverview,
                style: TextStyle(
                  fontSize: Dimensions.px16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              SizedBox(height: Dimensions.px10.h),
             // const HomeChart(), // no more controller lookup needed
            ],
          ),
        ),
      ),
    );
  }
}

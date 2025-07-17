// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/persentation/view_model/home_contoller/home_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:get/get_state_manager/src/simple/get_view.dart';
//
// class DashboardGrid extends GetView<HomeController> {
//   const DashboardGrid({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     final screenWidth = MediaQuery.of(context).size.width;
//     final crossAxisCount = screenWidth < 320.w ? 1 : 2;
//
//     return Obx(() {
//       final items = [
//         {'label': 'Organization', 'icon': Icons.business, 'color': Colors.indigo, 'value': controller.dashboardData.value?.counts?.organizations.toString() ?? "0"},
//         {'label': 'Branch', 'icon': Icons.apartment, 'color': Colors.teal, 'value': controller.dashboardData.value?.counts?.branches.toString() ?? "0"},
//         {'label': 'Department', 'icon': Icons.account_tree, 'color': Colors.blue, 'value': controller.dashboardData.value?.counts?.departments.toString() ?? "0"},
//         {'label': 'Users', 'icon': Icons.people, 'color': Colors.deepPurple, 'value': controller.dashboardData.value?.counts?.users.toString() ?? "0"},
//         {'label': 'Assets', 'icon': Icons.devices, 'color': Colors.orange, 'value': controller.dashboardData.value?.counts?.assets.toString() ?? "0"},
//       ];
//
//       if (controller.isLoading.value) {
//         return  Center(child: Helper.platformProgressWidget());
//       }
//
//       if (controller.dashboardData.value == null) {
//         return  Center(
//           child: Text(
//             "No Data",
//             style: TextStyle(fontSize: Dimensions.px16.sp, color: Colors.black54),
//           ),
//         );
//       }
//
//       return GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         padding: EdgeInsets.symmetric(horizontal: 12.w),
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: crossAxisCount,
//           crossAxisSpacing: Dimensions.px12.w,
//           mainAxisSpacing: Dimensions.px12.h,
//           childAspectRatio: 1.7,
//         ),
//         itemCount: items.length,
//         itemBuilder: (_, index) {
//           final item = items[index];
//           final String label = item['label'] as String;
//           final String value = item['value'] as String;
//           final IconData icon = item['icon'] as IconData;
//           final Color color = item['color'] as Color;
//
//           return Material(
//             color: Colors.white,
//             elevation: 9,
//             shadowColor: Colors.blue.shade50,
//             borderRadius: BorderRadius.circular(Dimensions.px12.r),
//             child: Padding(
//               padding: EdgeInsets.all(Dimensions.px12.r),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Icon(icon, color: color, size: Dimensions.px24.sp),
//                       SizedBox(width: Dimensions.px8.w),
//                       Expanded(
//                         child: Text(
//                           label,
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontSize: Dimensions.px13.sp,
//                             color: Colors.black87,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   Text(
//                     value,
//                     style: TextStyle(
//                       fontSize: Dimensions.px20.sp,
//                       fontWeight: FontWeight.bold,
//                       color: color,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       );
//     }) ;
//   }
// }
// //
//
// //
// // import 'package:assest_managment/core/constants/dimensions_constant.dart';
// // import 'package:assest_managment/core/utils/helper.dart';
// // import 'package:assest_managment/persentation/view_model/home_contoller/home_controller.dart';
// // import 'package:assest_managment/persentation/view_model/drawer_controller/drawer_controller.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:get/get.dart';
// //
// // class DashboardGrid extends GetView<HomeController> {
// //   const DashboardGrid({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final screenWidth = MediaQuery.of(context).size.width;
// //     final crossAxisCount = screenWidth < 320.w ? 1 : 2;
// //     final navController = Get.find<NavigationController>(); // ✅ Use NavigationController
// //
// //     return Obx(() {
// //       final items = [
// //         {'label': 'Organization', 'icon': Icons.business, 'color': Colors.indigo, 'value': controller.dashboardData.value?.counts?.organizations.toString() ?? "0", 'index': 1},
// //         {'label': 'Branch', 'icon': Icons.apartment, 'color': Colors.teal, 'value': controller.dashboardData.value?.counts?.branches.toString() ?? "0", 'index': 2},
// //         {'label': 'Department', 'icon': Icons.account_tree, 'color': Colors.blue, 'value': controller.dashboardData.value?.counts?.departments.toString() ?? "0", 'index': 3},
// //         {'label': 'Users', 'icon': Icons.people, 'color': Colors.deepPurple, 'value': controller.dashboardData.value?.counts?.users.toString() ?? "0", 'index': 4},
// //         {'label': 'Assets', 'icon': Icons.devices, 'color': Colors.orange, 'value': controller.dashboardData.value?.counts?.assets.toString() ?? "0", 'index': 5},
// //       ];
// //
// //       if (controller.isLoading.value) {
// //         return Center(child: Helper.platformProgressWidget());
// //       }
// //
// //       if (controller.dashboardData.value == null) {
// //         return Center(
// //           child: Text(
// //             "No Data",
// //             style: TextStyle(fontSize: Dimensions.px16.sp, color: Colors.black54),
// //           ),
// //         );
// //       }
// //
// //       return GridView.builder(
// //         shrinkWrap: true,
// //         physics: const NeverScrollableScrollPhysics(),
// //         padding: EdgeInsets.symmetric(horizontal: 12.w),
// //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //           crossAxisCount: crossAxisCount,
// //           crossAxisSpacing: Dimensions.px12.w,
// //           mainAxisSpacing: Dimensions.px12.h,
// //           childAspectRatio: 1.7,
// //         ),
// //         itemCount: items.length,
// //         itemBuilder: (_, index) {
// //           final item = items[index];
// //           final String label = item['label'] as String;
// //           final String value = item['value'] as String;
// //           final IconData icon = item['icon'] as IconData;
// //           final Color color = item['color'] as Color;
// //           final int pageIndex = item['index'] as int;
// //
// //           return GestureDetector(
// //             onTap: () => navController.changePage(pageIndex), // ✅ Use drawer logic
// //             child: Material(
// //               color: Colors.white,
// //               elevation: 9,
// //               shadowColor: Colors.blue.shade50,
// //               borderRadius: BorderRadius.circular(Dimensions.px12.r),
// //               child: Padding(
// //                 padding: EdgeInsets.all(Dimensions.px12.r),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     Row(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Icon(icon, color: color, size: Dimensions.px24.sp),
// //                         SizedBox(width: Dimensions.px8.w),
// //                         Expanded(
// //                           child: Text(
// //                             label,
// //                             maxLines: 2,
// //                             overflow: TextOverflow.ellipsis,
// //                             style: TextStyle(
// //                               fontSize: Dimensions.px13.sp,
// //                               color: Colors.black87,
// //                               fontWeight: FontWeight.w600,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                     Text(
// //                       value,
// //                       style: TextStyle(
// //                         fontSize: Dimensions.px20.sp,
// //                         fontWeight: FontWeight.bold,
// //                         color: color,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           );
// //         },
// //       );
// //     });
// //   }
// // }



//with tap routes
// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/persentation/view_model/home_contoller/home_controller.dart';
// import 'package:assest_managment/persentation/view_model/drawer_controller/drawer_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class DashboardGrid extends GetView<HomeController> {
//   const DashboardGrid({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final crossAxisCount = screenWidth < 320.w ? 1 : 2;
//     final navController = Get.find<NavigationController>();
//     final userRole = SharedPreference.getUserRole();
//
//     return Obx(() {
//       if (controller.isLoading.value) {
//         return Center(child: Helper.platformProgressWidget());
//       }
//
//       if (controller.dashboardData.value == null) {
//         return Center(
//           child: Text(
//             "No Data",
//             style: TextStyle(fontSize: Dimensions.px16.sp, color: Colors.black54),
//           ),
//         );
//       }
//
//       final List<Map<String, dynamic>> superAdminItems = [
//         {
//           'label': 'Organization',
//           'icon': Icons.business,
//           'color': Colors.indigo,
//           'value': controller.dashboardData.value?.counts?.organizations.toString() ?? "0",
//           'index': 1
//         },
//         {
//           'label': 'Branch',
//           'icon': Icons.apartment,
//           'color': Colors.teal,
//           'value': controller.dashboardData.value?.counts?.branches.toString() ?? "0",
//           'index': 2
//         },
//         {
//           'label': 'Department',
//           'icon': Icons.account_tree,
//           'color': Colors.blue,
//           'value': controller.dashboardData.value?.counts?.departments.toString() ?? "0",
//           'index': 3
//         },
//         {
//           'label': 'Users',
//           'icon': Icons.people,
//           'color': Colors.deepPurple,
//           'value': controller.dashboardData.value?.counts?.users.toString() ?? "0",
//           'index': 4
//         },
//         {
//           'label': 'Assets',
//           'icon': Icons.devices,
//           'color': Colors.orange,
//           'value': controller.dashboardData.value?.counts?.assets.toString() ?? "0",
//           'index': 5
//         },
//       ];
//
//       final List<Map<String, dynamic>> adminItems = [
//         {
//           'label': 'Branch',
//           'icon': Icons.apartment,
//           'color': Colors.teal,
//           'value': controller.dashboardData.value?.counts?.branches.toString() ?? "0",
//           'index': 2
//         },
//         {
//           'label': 'Department',
//           'icon': Icons.account_tree,
//           'color': Colors.blue,
//           'value': controller.dashboardData.value?.counts?.departments.toString() ?? "0",
//           'index': 3
//         },
//         {
//           'label': 'Users',
//           'icon': Icons.people,
//           'color': Colors.deepPurple,
//           'value': controller.dashboardData.value?.counts?.users.toString() ?? "0",
//           'index': 4
//         },
//         {
//           'label': 'Assets',
//           'icon': Icons.devices,
//           'color': Colors.orange,
//           'value': controller.dashboardData.value?.counts?.assets.toString() ?? "0",
//           'index': 5
//         },
//       ];
//
//       final items = (userRole == 'ADMIN' || userRole == 'MANAGER') ? adminItems : superAdminItems;
//
//       return GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         padding: EdgeInsets.symmetric(horizontal: 12.w),
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: crossAxisCount,
//           crossAxisSpacing: Dimensions.px12.w,
//           mainAxisSpacing: Dimensions.px12.h,
//           childAspectRatio: 1.7,
//         ),
//         itemCount: items.length,
//         itemBuilder: (_, index) {
//           final item = items[index];
//           final String label = item['label'] as String;
//           final String value = item['value'] as String;
//           final IconData icon = item['icon'] as IconData;
//           final Color color = item['color'] as Color;
//           final int pageIndex = item['index'] as int;
//
//           return GestureDetector(
//             onTap: () => navController.changePage(pageIndex),
//             child: Material(
//               color: Colors.white,
//               elevation: 9,
//               shadowColor: Colors.blue.shade50,
//               borderRadius: BorderRadius.circular(Dimensions.px12.r),
//               child: Padding(
//                 padding: EdgeInsets.all(Dimensions.px12.r),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Icon(icon, color: color, size: Dimensions.px24.sp),
//                         SizedBox(width: Dimensions.px8.w),
//                         Expanded(
//                           child: Text(
//                             label,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: Dimensions.px13.sp,
//                               color: Colors.black87,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Text(
//                       value,
//                       style: TextStyle(
//                         fontSize: Dimensions.px20.sp,
//                         fontWeight: FontWeight.bold,
//                         color: color,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//     });
//   }
// }


//without tap routes
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/persentation/view_model/home_contoller/home_controller.dart';
import 'package:assest_managment/persentation/view_model/drawer_controller/drawer_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DashboardGrid extends GetView<HomeController> {
  const DashboardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth < 320.w ? 1 : 2;
    final navController = Get.find<NavigationController>();
    final userRole = SharedPreference.getUserRole();

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: Helper.platformProgressWidget());
      }

      if (controller.dashboardData.value == null) {
        return Center(
          child: Text(
            "No Data",
            style: TextStyle(fontSize: Dimensions.px16.sp, color: Colors.black54),
          ),
        );
      }

      // Define cards for each role
      final List<Map<String, dynamic>> superAdminItems = [
        {'label': 'Users', 'icon': Icons.groups, 'color': Colors.deepPurple, 'value': controller.dashboardData.value?.counts?.users.toString() ?? "0", 'index': 1},
        {'label': 'Organization', 'icon': Icons.business, 'color': Colors.indigo, 'value': controller.dashboardData.value?.counts?.organizations.toString() ?? "0", 'index': 2},
        {'label': 'Branch', 'icon': Icons.share, 'color': Colors.teal, 'value': controller.dashboardData.value?.counts?.branches.toString() ?? "0", 'index': 3},
        {'label': 'Department', 'icon': Icons.shopping_bag_outlined, 'color': Colors.blue, 'value': controller.dashboardData.value?.counts?.departments.toString() ?? "0", 'index': 4},
        {'label': 'Assets', 'icon': Icons.add_box, 'color': Colors.orange, 'value': controller.dashboardData.value?.counts?.assets.toString() ?? "0", 'index': 5},

      ];

      final List<Map<String, dynamic>> adminItems = [
        {'label': 'Users', 'icon': Icons.people, 'color': Colors.deepPurple, 'value': controller.dashboardData.value?.counts?.users.toString() ?? "0", 'index': 1},
        // Organization excluded
        {'label': 'Branch', 'icon': Icons.share, 'color': Colors.teal, 'value': controller.dashboardData.value?.counts?.branches.toString() ?? "0", 'index': 3},
        {'label': 'Department', 'icon': Icons.shopping_bag_outlined, 'color': Colors.blue, 'value': controller.dashboardData.value?.counts?.departments.toString() ?? "0", 'index': 4},
        {'label': 'Assets', 'icon': Icons.add_box, 'color': Colors.orange, 'value': controller.dashboardData.value?.counts?.assets.toString() ?? "0", 'index': 5},
      ];

      // Pick list based on role
      final items = (userRole == 'ADMIN') ? adminItems : superAdminItems;

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 1.r),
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
          final int pageIndex = item['index'] as int;

          return GestureDetector(
            // onTap: () => navController.changePage(pageIndex), // Tap disabled for all
            child: Material(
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
            ),
          );

        },
      );
    });
  }
}

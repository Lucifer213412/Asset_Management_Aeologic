// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/dialog_box_widget.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
// import 'package:assest_managment/persentation/view/department/ui/widget/department_filter.dart';
// import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
// import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
//
// import 'package:get/get.dart';
//
// import 'department_form.dart';
//
// class DepartmentView extends GetView<DepartmentController> {
//   const DepartmentView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // final controller = Get.put(DepartmentController());
//
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text(AppString.departments),
//         // actions: [
//         //   IconButton(
//         //     icon: const Icon(Icons.filter_alt_outlined),
//         //     onPressed: showDepartmentFilterBottomSheet,
//         //   ),
//         // ],
//       ),
//       drawer: const AppDrawer(),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: Helper.platformProgressWidget());
//         }
//         if (controller.departmentList == []) {
//           return const Center(child: Text(AppString.noDepartments));
//         }
//
//         return Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//               child: TextField(
//                 controller: controller.departmentSearchController,
//                 onSubmitted: (val) {
//                   controller.fetchDepartment(search: val.trim());
//                 },
//                 decoration: InputDecoration(
//                   hintText: "Search department name...",
//                   prefixIcon: const Icon(Icons.search),
//                   suffixIcon:
//                       controller.departmentSearchController.text.isNotEmpty
//                           ? IconButton(
//                               icon: const Icon(Icons.clear),
//                               onPressed: () {
//                                 controller.departmentSearchController.clear();
//                                 controller.fetchDepartment();
//                               },
//                             )
//                           : null,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10.r),
//                   ),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: SlidableAutoCloseBehavior(
//                 child: ListView.builder(
//                   // itemCount: controller.departmentList.length,
//                   // itemBuilder: (context, index) {
//                   //   final dummyDept = controller.dummyDepartmentList[index];
//                   controller: controller.scrollController,
//                   itemCount: controller.departmentList.length +
//                       (controller.isPaginationLoading.value ? 1 : 0),
//                   itemBuilder: (context, index) {
//                     if (index == controller.departmentList.length) {
//                       return const Padding(
//                         padding: EdgeInsets.all(16.0),
//                         child: Center(child: CircularProgressIndicator()),
//                       );
//                     }
//                     final dept = controller.departmentList[index];
//
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 12, vertical: 6),
//                       child: Slidable(
//                         key: ValueKey(dept.id),
//                         endActionPane: ActionPane(
//                           motion: const ScrollMotion(),
//                           children: [
//                             SlidableAction(
//                               onPressed: (_) => showDepartmentFormDialog(
//                                   isEdit: true, department: dept),
//                               backgroundColor: Colors.blue.shade100,
//                               foregroundColor: Colors.blue.shade800,
//                               icon: Icons.edit,
//                               borderRadius:
//                                   BorderRadius.circular(Dimensions.px12.r),
//                             ),
//                             SlidableAction(
//                               onPressed: (_) =>
//                                   DialogsBox.showDeleteSelectedDialog(
//                                 context: context,
//                                 name: dept.departmentName ?? '',
//                                 onConfirm: () {
//                                   Get.back();
//                                   controller
//                                       .deleteDepartment(dept.id.toString());
//                                 },
//                                 onCancel: () {
//                                   Get.back();
//                                   controller.selectedIds.clear();
//                                 },
//                                 title: AppString.department,
//                                 subtitle: '',
//                               ),
//                               backgroundColor: Colors.red.shade100,
//                               foregroundColor: Colors.red.shade800,
//                               icon: Icons.delete,
//                               borderRadius:
//                                   BorderRadius.circular(Dimensions.px12.r),
//                             ),
//                           ],
//                         ),
//                         child: Card(
//                           elevation: 3,
//                           shape: RoundedRectangleBorder(
//                               borderRadius:
//                                   BorderRadius.circular(Dimensions.px12.r)),
//                           child: ListTile(
//                             leading: CircleAvatar(
//                               backgroundColor: Colors.blue.shade50,
//                               child: Text(
//                                 '${index + 1}',
//                                 style: TextStyle(
//                                   color: Colors.blue.shade800,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                             title: Text(dept.departmentName ?? '',
//                                 style: Theme.of(context).textTheme.titleMedium),
//                             subtitle: Text(
//                                 '${AppString.branchId} ${dept.branch?.branchName ?? ''}',
//                                 style: Theme.of(context).textTheme.bodySmall),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: showDepartmentFormDialog,
//       //   child: const Icon(Icons.add),
//       // ),
//       floatingActionButton: Obx(() => controller.isLoading.value
//           ? const SizedBox.shrink()
//           : FloatingActionButton(
//               onPressed: controller.isLoading.value
//                   ? null
//                   : () => showDepartmentFormDialog(),
//               child: const Icon(Icons.add),
//             )),
//     );
//   }
//
//   // void showDepartmentFilterBottomSheet() {
//   //   Get.bottomSheet(const DepartmentFilterSheet(), isScrollControlled: true);
//   // }
//
//   void showDepartmentFormDialog(
//       {bool isEdit = false, DepartmentData? department}) {
//     Get.dialog(
//       DepartmentFormDialog(isEdit: isEdit, department: department),
//       barrierDismissible: false,
//     );
//   }
// }
//
// // class DepartmentView extends StatelessWidget {
// //   const DepartmentView({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final controller = Get.put(DepartmentController());
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text(AppString.departments),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.filter_alt),
// //             onPressed: showDepartmentFilterBottomSheet,
// //           )
// //         ],
// //       ),
// //       drawer: const AppDrawer(),
// //       body: Obx(() {
// //         if (controller.isLoading.value) {
// //           return const Center(child: CircularProgressIndicator());
// //         }
// //         if (controller.departmentList.isEmpty) {
// //           return const Center(child: Text(AppString.noDepartments));
// //         }
// //
// //         return ListView.builder(
// //           itemCount: controller.departmentList.length,
// //           itemBuilder: (_, index) {
// //             final dept = controller.departmentList[index];
// //             return DepartmentTile(
// //               department: dept,
// //               onEdit: () => showDepartmentFormDialog(isEdit: true, department: dept),
// //               onDelete: () => DialogsBox.showDeleteSelectedDialog(
// //                 context: context,
// //                 name: dept.name,
// //                 onConfirm: () => controller.deleteDepartment(dept.id),
// //                 onCancel: () => controller.selectedIds.clear(),
// //                 title: AppString.department,
// //                 subtitle: '',
// //               ),
// //             );
// //           },
// //         );
// //       }),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: showDepartmentFormDialog,
// //         child: const Icon(Icons.add),
// //       ),
// //     );
// //   }
// //
// //   void showDepartmentFilterBottomSheet() {
// //     Get.bottomSheet(const DepartmentFilterSheet(), isScrollControlled: true);
// //   }
// //
// //   void showDepartmentFormDialog({bool isEdit = false, Department? department}) {
// //     Get.dialog(DepartmentFormDialog(isEdit: isEdit, department: department), barrierDismissible: false);
// //   }
// // }

import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/persentation/view/department/ui/widget/department_filter.dart';
import 'package:assest_managment/persentation/view/department/ui/widget/department_filter_bottom_sheet.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'department_form.dart';

class DepartmentView extends GetView<DepartmentController> {
  const DepartmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(AppString.departments),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                ),
                isScrollControlled: true,
                builder: (_) => DepartmentFilterBottomSheet(),
              );
            },
          ),
        ],

      ),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: Helper.platformProgressWidget());
        }

        return Column(
          children: [
            // 🔍 Always-visible Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: controller.departmentSearchController,
                onSubmitted: (val) {
                  controller.fetchDepartment(search: val.trim());
                },
                decoration: InputDecoration(
                  hintText: "Search department name...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: controller.departmentSearchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      controller.departmentSearchController.clear();
                      controller.fetchDepartment();
                    },
                  )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                cursorColor: Colors.blue,
              ),
            ),

            // 🧾 Department List or No Departments Text
            Expanded(
              child: controller.departmentList.isEmpty
                  ? const Center(child: Text(AppString.noDepartments))
                  : SlidableAutoCloseBehavior(
                child: ListView.builder(
                  physics: const ClampingScrollPhysics(),
                  controller: controller.scrollController,
                  itemCount: controller.departmentList.length +
                      (controller.isPaginationLoading.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == controller.departmentList.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final dept = controller.departmentList[index];

                    return Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: Slidable(
                        key: ValueKey(dept.id),
                        endActionPane: isSuperAdmin
                            ? null
                            : ActionPane(
                          motion: const ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (_) => showDepartmentFormDialog(
                                  isEdit: true, department: dept),
                              backgroundColor: Colors.blue.shade100,
                              foregroundColor: Colors.blue.shade800,
                              icon: Icons.edit,
                              borderRadius: BorderRadius.circular(Dimensions.px12.r),
                            ),
                            SlidableAction(
                              onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
                                context: context,
                                name: dept.departmentName ?? '',
                                onConfirm: () {
                                  Get.back();
                                  controller.deleteDepartment(dept.id.toString());
                                },
                                onCancel: () {
                                  Get.back();
                                  controller.selectedIds.clear();
                                },
                                title: AppString.department,
                                subtitle: '',
                              ),
                              backgroundColor: Colors.red.shade100,
                              foregroundColor: Colors.red.shade800,
                              icon: Icons.delete,
                              borderRadius: BorderRadius.circular(Dimensions.px12.r),
                            ),
                          ],
                        ),
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimensions.px12.r),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue.shade50,
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: Colors.blue.shade800,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              dept.departmentName ?? '',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            subtitle: Text(
                              '${AppString.branchId} ${dept.branch?.branchName ?? ''}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
      // body: Obx(() {
      //   if (controller.isLoading.value) {
      //     return Center(child: Helper.platformProgressWidget());
      //   }
      //
      //   if (controller.departmentList.length == 0) {
      //     return const Center(child: Text(AppString.noDepartments));
      //   }
      //
      //   return Column(
      //     children: [
      //       Padding(
      //         padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      //         child: TextField(
      //           controller: controller.departmentSearchController,
      //           onSubmitted: (val) {
      //             controller.fetchDepartment(search: val.trim());
      //           },
      //           decoration: InputDecoration(
      //             hintText: "Search department name...",
      //             prefixIcon: const Icon(Icons.search),
      //             suffixIcon: controller.departmentSearchController.text.isNotEmpty
      //                 ? IconButton(
      //               icon: const Icon(Icons.clear),
      //               onPressed: () {
      //                 controller.departmentSearchController.clear();
      //                 controller.fetchDepartment();
      //               },
      //             )
      //                 : null,
      //             border: OutlineInputBorder(
      //               borderRadius: BorderRadius.circular(10.r),
      //             ),
      //             focusedBorder: OutlineInputBorder(
      //               borderSide: const BorderSide(color: Colors.blue, width: 2),
      //               borderRadius: BorderRadius.circular(8),
      //             ),
      //           ),
      //           cursorColor: Colors.blue,
      //         ),
      //       ),
      //       Expanded(
      //         child: SlidableAutoCloseBehavior(
      //           child: ListView.builder(
      //             physics: ClampingScrollPhysics(),
      //             controller: controller.scrollController,
      //             itemCount: controller.departmentList.length +
      //                 (controller.isPaginationLoading.value ? 1 : 0),
      //             itemBuilder: (context, index) {
      //               if (index == controller.departmentList.length) {
      //                 return const Padding(
      //                   padding: EdgeInsets.all(16.0),
      //                   child: Center(child: CircularProgressIndicator()),
      //                 );
      //               }
      //
      //               final dept = controller.departmentList[index];
      //
      //               return Padding(
      //                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      //                 child: Slidable(
      //                   key: ValueKey(dept.id),
      //                   endActionPane: isSuperAdmin
      //                       ? null
      //                       : ActionPane(
      //                     motion: const ScrollMotion(),
      //                     children: [
      //                       SlidableAction(
      //                         onPressed: (_) => showDepartmentFormDialog(
      //                             isEdit: true, department: dept),
      //                         backgroundColor: Colors.blue.shade100,
      //                         foregroundColor: Colors.blue.shade800,
      //                         icon: Icons.edit,
      //                         borderRadius: BorderRadius.circular(Dimensions.px12.r),
      //                       ),
      //                       SlidableAction(
      //                         onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
      //                           context: context,
      //                           name: dept.departmentName ?? '',
      //                           onConfirm: () {
      //                             Get.back();
      //                             controller.deleteDepartment(dept.id.toString());
      //                           },
      //                           onCancel: () {
      //                             Get.back();
      //                             controller.selectedIds.clear();
      //                           },
      //                           title: AppString.department,
      //                           subtitle: '',
      //                         ),
      //                         backgroundColor: Colors.red.shade100,
      //                         foregroundColor: Colors.red.shade800,
      //                         icon: Icons.delete,
      //                         borderRadius: BorderRadius.circular(Dimensions.px12.r),
      //                       ),
      //                     ],
      //                   ),
      //                   child: Card(
      //                     elevation: 3,
      //                     shape: RoundedRectangleBorder(
      //                       borderRadius: BorderRadius.circular(Dimensions.px12.r),
      //                     ),
      //                     child: ListTile(
      //                       leading: CircleAvatar(
      //                         backgroundColor: Colors.blue.shade50,
      //                         child: Text(
      //                           '${index + 1}',
      //                           style: TextStyle(
      //                             color: Colors.blue.shade800,
      //                             fontWeight: FontWeight.bold,
      //                           ),
      //                         ),
      //                       ),
      //                       title: Text(
      //                         dept.departmentName ?? '',
      //                         style: Theme.of(context).textTheme.titleMedium,
      //                       ),
      //                       subtitle: Text(
      //                         '${AppString.branchId} ${dept.branch?.branchName ?? ''}',
      //                         style: Theme.of(context).textTheme.bodySmall,
      //                       ),
      //                     ),
      //                   ),
      //                 ),
      //               );
      //             },
      //           ),
      //         ),
      //       ),
      //     ],
      //   );
      // }),

      // Disable FAB for SuperAdmin
      floatingActionButton: Obx(() => controller.isLoading.value || isSuperAdmin
          ? const SizedBox.shrink()
          : FloatingActionButton(
        onPressed: () => showDepartmentFormDialog(),
        child: const Icon(Icons.add),
      )),
    );
  }

  void showDepartmentFormDialog({bool isEdit = false, DepartmentData? department}) {
    final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';
    if (isSuperAdmin) return; // Block dialog from opening

    Get.dialog(
      DepartmentFormDialog(isEdit: isEdit, department: department),
      barrierDismissible: false,
    );
  }


// void showDepartmentFormDialog({bool isEdit = false, DepartmentData? department}) {
  //   final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';
  //   if (isSuperAdmin) return; // Block dialog from opening
  //
  //   Get.dialog(
  //     DepartmentFormDialog(isEdit: isEdit, department: department),
  //     barrierDismissible: false,
  //   );
  // }
}

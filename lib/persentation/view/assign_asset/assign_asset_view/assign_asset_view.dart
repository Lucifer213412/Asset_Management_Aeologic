// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/dialog_box_widget.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/persentation/view/asset/widget/asset_filter_bottom_sheet.dart';
// import 'package:assest_managment/persentation/view/assign_asset/add_assign_asset/add_assign_asset_view.dart';
// import 'package:assest_managment/persentation/view/assign_asset/widget/assign_asset_filter_bottom_sheet.dart';
// import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
// import 'package:assest_managment/persentation/view_model/assign_asset_controller/assign_asset_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:get/get.dart';
//
// class AssignAssetView extends GetView<AssignAssetController> {
//   const AssignAssetView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(AppString.ucAssets),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.filter_alt),
//             onPressed: () {
//               showModalBottomSheet(
//                 context: context,
//                 isScrollControlled: true,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//                 ),
//                 builder: (_) => AssignAssetFilterBottomSheet(),
//               );
//             },
//           ),
//         ],
//       ),
//       // appBar: AppBar(
//       //   title: const Text("Assign Asset"),
//       //   centerTitle: true,
//       // ),
//       drawer: const AppDrawer(),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: Helper.platformProgressWidget());
//         }
//
//         if (controller.assignAssetList.isEmpty) {
//           return const Center(child: Text("No Assignments Found"));
//         }
//
//         return ListView.separated(
//           padding: EdgeInsets.all(Dimensions.px16.r),
//           itemCount: controller.assignAssetList.length,
//           separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
//           itemBuilder: (_, index) {
//             final item = controller.assignAssetList[index];
//             final assetName = item.asset?.assetName ?? "";
//             final userName = item.user?.userName ?? "";
//             final status = item.status ?? "";
//
//             return Slidable(
//               key: ValueKey(item.id),
//               endActionPane: isSuperAdmin
//                   ? null
//                   : ActionPane(
//                 motion: const ScrollMotion(),
//                 children: [
//                   _buildSlidableAction(
//                     color: Colors.blue.shade100,
//                     iconColor: Colors.blue.shade800,
//                     icon: Icons.edit,
//                     onPressed: (_) {
//                       Get.to(() => const AddAssignAssetPage(isEdit: true));
//                     },
//                   ),
//                   _buildSlidableAction(
//                     color: Colors.red.shade100,
//                     iconColor: Colors.red,
//                     icon: Icons.delete,
//                     onPressed: (_) => _confirmDelete(context, item.id ?? ''),
//                   ),
//                 ],
//               ),
//               child: Card(
//                 elevation: 2,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
//                 child: ListTile(
//                   contentPadding:
//                   EdgeInsets.symmetric(horizontal: Dimensions.px16.h, vertical: Dimensions.px10.w),
//                   leading: CircleAvatar(
//                     backgroundColor: Colors.blue.shade50,
//                     child: Text(
//                       '${index + 1}',
//                       style: TextStyle(
//                         color: Colors.blue.shade800,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   title: Text(assetName, style: Theme.of(context).textTheme.titleMedium),
//                   subtitle: Text("Assigned to: $userName  •  Status: $status"),
//                 ),
//               ),
//             );
//           },
//         );
//       }),
//       floatingActionButton: Obx(() => controller.isLoading.value || isSuperAdmin
//           ? const SizedBox.shrink()
//           : FloatingActionButton(
//         onPressed: () {
//           Get.to(() => const AddAssignAssetPage());
//         },
//         child: const Icon(Icons.add),
//       )),
//     );
//   }
//
//   Widget _buildSlidableAction({
//     required Color color,
//     required Color iconColor,
//     required IconData icon,
//     required Function(BuildContext) onPressed,
//   }) {
//     return SlidableAction(
//       onPressed: onPressed,
//       backgroundColor: color,
//       foregroundColor: iconColor,
//       icon: icon,
//       borderRadius: BorderRadius.circular(Dimensions.px12.r),
//     );
//   }
//
//   void _confirmDelete(BuildContext context, String assignmentId) {
//     DialogsBox.showDeleteSelectedDialog(
//       context: context,
//       name: assignmentId,
//       title: "Assigned Asset",
//       subtitle: '',
//       onConfirm: () {
//         Get.back();
//         controller.deleteAssignAsset(assignmentId);
//       },
//       onCancel: () => Get.back(),
//     );
//   }
// }
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/persentation/view/assign_asset/add_assign_asset/add_assign_asset_view.dart';
import 'package:assest_managment/persentation/view/assign_asset/widget/assign_asset_filter_bottom_sheet.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/assign_asset_controller/assign_asset_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

class AssignAssetView extends GetView<AssignAssetController> {
  const AssignAssetView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppString.ucAssignAssets),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                ),
                builder: (_) => AssignAssetFilterBottomSheet(),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),

      body: Obx(() {
        return Column(
          children: [
            // ✅ Search Field (Always visible)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: controller.assignAssetSearchController,
                onSubmitted: (val) {
                  controller.getAssignAssetList(search: val.trim());
                },
                decoration: InputDecoration(
                  hintText: "Search asset or user name...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: controller.assignAssetSearchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      controller.assignAssetSearchController.clear();
                      controller.getAssignAssetList(search: '');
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

            // ✅ Main Content (List or Empty Message)
            Expanded(
              child: !controller.isFirstFetchDone.value
                  ? Center(child: Helper.platformProgressWidget()) // ⏳ Don't show anything before first fetch
                  : controller.isLoading.value
                  ? Center(child: Helper.platformProgressWidget())
                  : controller.assignAssetList.isEmpty
                  ? const Center(child: Text("No Assignments Found"))
                  : SlidableAutoCloseBehavior(
              child: ListView.separated(
                  padding: EdgeInsets.all(Dimensions.px16.r),
                  itemCount: controller.assignAssetList.length,
                  separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
                  itemBuilder: (_, index) {
                    final item = controller.assignAssetList[index];
                    final assetName = item.asset?.assetName ?? "";
                    final userName = item.user?.userName ?? "";
                    final status = item.status ?? "";

                    return Slidable(
                      key: ValueKey(item.id),
                      endActionPane: isSuperAdmin
                          ? null
                          : ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          _buildSlidableAction(
                            color: Colors.blue.shade100,
                            iconColor: Colors.blue.shade800,
                            icon: Icons.edit,
                            onPressed: (_) {
                              Get.to(() =>
                              const AddAssignAssetPage(isEdit: true));
                            },
                          ),
                          _buildSlidableAction(
                            color: Colors.red.shade100,
                            iconColor: Colors.red,
                            icon: Icons.delete,
                            onPressed: (_) =>
                                _confirmDelete(context, item.id ?? ''),
                          ),
                        ],
                      ),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimensions.px12.r)),
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: Dimensions.px16.h,
                              vertical: Dimensions.px10.w),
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
                          title: Text(assetName,
                              style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Text("Assigned to: $userName  •  Status: $status"),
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

      floatingActionButton: Obx(() => controller.isLoading.value || isSuperAdmin
          ? const SizedBox.shrink()
          : FloatingActionButton(
        onPressed: () {
          Get.to(() => const AddAssignAssetPage());
        },
        child: const Icon(Icons.add),
      )),
    );
  }

  Widget _buildSlidableAction({
    required Color color,
    required Color iconColor,
    required IconData icon,
    required Function(BuildContext) onPressed,
  }) {
    return SlidableAction(
      onPressed: onPressed,
      backgroundColor: color,
      foregroundColor: iconColor,
      icon: icon,
      borderRadius: BorderRadius.circular(Dimensions.px12.r),
    );
  }

  void _confirmDelete(BuildContext context, String assignmentId) {
    DialogsBox.showDeleteSelectedDialog(
      context: context,
      name: assignmentId,
      title: "Assigned Asset",
      subtitle: '',
      onConfirm: () {
        Get.back();
        controller.deleteAssignAsset(assignmentId);
      },
      onCancel: () => Get.back(),
    );
  }
}

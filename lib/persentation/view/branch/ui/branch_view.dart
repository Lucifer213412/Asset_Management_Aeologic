import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/persentation/view/branch/ui/widget/branch_bottom_sheet.dart';
import 'package:assest_managment/persentation/view/branch/ui/widget/branch_create_edit_dialog.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';

class BranchPage extends GetView<BranchController> {
  const BranchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(AppString.branches),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.filter_alt),
        //     onPressed: () {
        //       showModalBottomSheet(
        //         context: context,
        //         shape: RoundedRectangleBorder(
        //           borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        //         ),
        //         isScrollControlled: true,
        //         builder: (_) => BranchFilterBottomSheet(),
        //       );
        //     },
        //
        //   ),
        // ],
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
                controller: controller.branchSearchController,
                onSubmitted: (val) => controller.getAllBranches(search: val.trim()),
                decoration: InputDecoration(
                  hintText: "Search Branch...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: controller.branchSearchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      controller.branchSearchController.clear();
                      controller.getAllBranches();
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

            Expanded(
              child: controller.branchList.isEmpty
                  ? Center(
                child: Text(
                  AppString.noBranch,
                  style: TextStyle(fontSize: Dimensions.px16.sp, color: Colors.black54),
                ),
              )
                  : SlidableAutoCloseBehavior(
                child: ListView.builder(
                  physics: const ClampingScrollPhysics(),
                  controller: controller.scrollController,
                  padding: EdgeInsets.all(12.r),
                  itemCount: controller.branchList.length +
                      (controller.isPaginationLoading.value ? 1 : 0),
                  itemBuilder: (_, index) {
                    if (index == controller.branchList.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator(color: Colors.blue,)),
                      );
                    }

                    final branch = controller.branchList[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: Slidable(
                        key: ValueKey(branch.id),
                        endActionPane: isSuperAdmin
                            ? null
                            : ActionPane(
                          motion: const DrawerMotion(),
                          extentRatio: 0.45,
                          children: [
                            SlidableAction(
                              onPressed: (_) =>
                                  showCreateBranchDialog(isEdit: true, branch: branch),
                              backgroundColor: Colors.blue.shade100,
                              foregroundColor: Colors.blue.shade800,
                              icon: Icons.edit,
                              borderRadius: BorderRadius.circular(Dimensions.px12.r),
                            ),
                            SlidableAction(
                              onPressed: (_) {
                                DialogsBox.showDeleteSelectedDialog(
                                  context: context,
                                  name: branch.branchName ?? '',
                                  onConfirm: () {
                                    Get.back();
                                    controller.deleteBranchById(branch.id ?? '');
                                  },
                                  onCancel: () {
                                    controller.selectedIds.clear();
                                    Get.back();
                                  },
                                  title: AppString.branch,
                                  subtitle: '',
                                );
                              },
                              backgroundColor: Colors.red.shade100,
                              foregroundColor: Colors.red.shade800,
                              icon: Icons.delete,
                              borderRadius: BorderRadius.circular(Dimensions.px12.r),
                            ),
                          ],
                        ),
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimensions.px10.r),
                          ),
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(horizontal: Dimensions.px16.w),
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
                              branch.branchName ?? '',
                              style: TextStyle(
                                fontSize: Dimensions.px16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              '${branch.city ?? ''}, ${branch.state ?? ''}',
                              style: const TextStyle(color: Colors.black54),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            if (controller.selectedIds.isNotEmpty && !isSuperAdmin)
              Padding(
                padding: const EdgeInsets.all(10),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Dimensions.px10.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.px20.w,
                      vertical: Dimensions.px12.h,
                    ),
                  ),
                  icon: const Icon(Icons.delete),
                  label: const Text(AppString.deleteSelected),
                  onPressed: () => DialogsBox.showDeleteAllDialog(
                    context: context,
                    onConfirm: () {
                      for (final id in controller.selectedIds) {
                        controller.deleteBranchById(id.toString());
                      }
                      controller.selectedIds.clear();
                      Get.back();
                    },
                    onCancel: () {
                      controller.selectedIds.clear();
                      Get.back();
                    },
                    title: AppString.branches,
                    subtitle: '',
                  ),
                ),
              ),
          ],
        );
      }),
      floatingActionButton: Obx(() {
        if (controller.isLoading.value || isSuperAdmin) {
          return const SizedBox.shrink();
        }

        return FloatingActionButton(
          onPressed: controller.isAddButtonLoading.value
              ? null // Disable button while loading
              : () {
            controller.isAddButtonLoading.value = true;
            showCreateBranchDialog().whenComplete(() {
              controller.isAddButtonLoading.value = false;
            });
          },
          child: controller.isAddButtonLoading.value
              ? const SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          )
              : const Icon(Icons.add),
        );
      }),

    );
  }
}


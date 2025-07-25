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
        //         builder: (_) => DepartmentFilterBottomSheet(),
        //       );
        //     },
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
                        child: Center(child: CircularProgressIndicator( color: Colors.blue,)),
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

}

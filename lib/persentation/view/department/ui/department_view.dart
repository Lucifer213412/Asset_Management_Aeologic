import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/domain/model/department/department_model.dart';
import 'package:assest_managment/persentation/view/department/ui/widget/department_filter.dart';
import 'package:assest_managment/persentation/view/department/ui/widget/department_tile.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'department_form.dart';

class DepartmentView extends StatelessWidget {
  const DepartmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DepartmentController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppString.departments),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () => showDepartmentFilterBottomSheet(),
          )
        ],
      ),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
        if (controller.departmentList.isEmpty) return const Center(child: Text("No departments found"));

        return ListView.builder(
          itemCount: controller.departmentList.length,
          itemBuilder: (_, index) {
            final dept = controller.departmentList[index];
            return DepartmentTile(
              department: dept,
              onEdit: () => showDepartmentFormDialog(isEdit: true,department: dept),
              onDelete: () => DialogsBox.showDeleteSelectedDialog(context: context,name: dept.name, onConfirm: () { controller.deleteDepartment(dept.id); }, onCancel: () {
              controller.selectedIds.clear();
            }, title: AppString.department, subtitle: ''),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDepartmentFormDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
  void showDepartmentFilterBottomSheet() {
    Get.bottomSheet(const DepartmentFilterSheet(), isScrollControlled: true);
  }
  void showDepartmentFormDialog({bool isEdit = false, Department? department}) {
    Get.dialog(DepartmentFormDialog(isEdit: isEdit, department: department), barrierDismissible: false);
  }
}



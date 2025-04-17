// lib/modules/branch/widgets/create_branch_dialog.dart

import 'package:assest_managment/domain/model/branch/branch_model.dart';
import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void showCreateBranchDialog({bool isEdit = false, Branch? branch}) async {
  final branchController = Get.put(BranchController());
  final orgController = Get.put(OrganizationController());

  final nameCtrl = TextEditingController(text: branch?.name ?? '');
  final locCtrl = TextEditingController(text: branch?.location ?? '');
  final selectedOrg = RxnInt(branch?.organizationId);

  if (!isEdit) await orgController.fetchData();

  Get.dialog(
    AlertDialog(
      title: Text(isEdit ? 'Edit Branch' : 'Create Branch'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(label: 'Branch Name', controller: nameCtrl),
            const SizedBox(height: 10),
            CustomTextField(label: 'Location', controller: locCtrl),
            const SizedBox(height: 10),
            if (!isEdit)
              Obx(() => DropdownButtonFormField<int>(
                value: selectedOrg.value,
                items: orgController.organizationList
                    .map((org) =>
                    DropdownMenuItem(value: org.id, child: Text(org.name)))
                    .toList(),
                onChanged: (val) => selectedOrg.value = val,
                decoration:
                const InputDecoration(labelText: 'Select Organization'),
              )),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () {
            if (nameCtrl.text.isEmpty ||
                locCtrl.text.isEmpty ||
                (!isEdit && selectedOrg.value == null)) {
              Get.snackbar('Error', 'All fields are required');
              return;
            }
            if (isEdit) {
              branchController.editBranch(
                  branch!.id, nameCtrl.text.trim(), locCtrl.text.trim());
            } else {
              branchController.addBranch(
                  nameCtrl.text.trim(), locCtrl.text.trim(), selectedOrg.value!);
            }
            Get.back();
          },
          child: Text(isEdit ? 'Update' : 'Create'),
        ),
      ],
    ),
  );
}

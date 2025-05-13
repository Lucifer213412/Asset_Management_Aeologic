// lib/modules/branch/widgets/create_branch_dialog.dart

import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/domain/model/branch/branch_model.dart';
import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showCreateBranchDialog({bool isEdit = false, DummyBranch? branch}) async {
  final branchController = Get.put(BranchController());
  final orgController = Get.put(OrganizationController());

  final nameCtrl = TextEditingController(text: branch?.name ?? '');
  final locCtrl = TextEditingController(text: branch?.location ?? '');
  final selectedOrg = RxnInt(branch?.organizationId);
  final formKey = GlobalKey<FormState>();

  if (!isEdit && orgController.dummyOrganizationList.isEmpty) {
    await orgController.fetchData();
  }

  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text(isEdit ? AppString.editOrganization : AppString.newOrganization),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                label: AppString.nameBranch,
                controller: nameCtrl,
                validator: Validators.validateName,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: AppString.location,
                controller: locCtrl,
                validator: Validators.validateName,
              ),
              const SizedBox(height: 10),
              if (!isEdit)
                Obx(() => DropdownButtonFormField<int>(
                  value: selectedOrg.value,
                  items: orgController.dummyOrganizationList
                      .map((org) => DropdownMenuItem(
                      value: org.id, child: Text(org.name)))
                      .toList(),
                  onChanged: (val) => selectedOrg.value = val,
                  decoration:  InputDecoration(
                    labelText: AppString.selectOrganization,
                    fillColor: Colors.blue.shade50,
                    filled: true,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) =>
                  value == null ? AppString.pleaseSelectOrganization : null,
                )),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: Get.back,
          child: const Text(AppString.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              if (isEdit) {
                branchController.editBranch(
                    branch!.id, nameCtrl.text.trim(), locCtrl.text.trim());
              } else {
                branchController.addBranch(
                    nameCtrl.text.trim(), locCtrl.text.trim(), selectedOrg.value!);
              }
              Get.back();
            }
          },
          child: Text(isEdit ? AppString.update : AppString.create),
        ),
      ],
    ),
  );
}


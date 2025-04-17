import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';



class OrganizationView extends StatelessWidget {
  const OrganizationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrganizationController());

    return Scaffold(
      appBar: AppBar(title: const Text(AppString.organization)),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.organizationList.isEmpty) {
          return const Center(child: Text(AppString.noOrganization));
        }

        return Column(
          children: [
            if (controller.organizationList.isNotEmpty)
              CheckboxListTile(
                title: const Text(AppString.selectAll),
                value: controller.selectedIds.length == controller.organizationList.length,
                onChanged: (value) => controller.toggleSelectAll(value ?? false),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: controller.organizationList.length,
                itemBuilder: (_, index) {
                  final org = controller.organizationList[index];
                  return Obx(() => ListTile(
                    leading: Checkbox(
                      value: controller.selectedIds.contains(org.id),
                      onChanged: (_) => controller.toggleSelection(org.id),
                    ),
                    title: Text(org.name),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => showCreateOrganizationDialog(
                              isEdit: true, org: org),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => DialogsBox.showDeleteSelectedDialog(context: context,name: org.name, onConfirm: () { controller.deleteOrganizationById(org.id); }, onCancel: () {
                            controller.selectedIds.clear();
                          }, title: AppString.organization, subtitle: ''),
                        ),
                      ],
                    ),
                  ));
                },
              ),
            ),
            if (controller.selectedIds.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(10),
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.delete),
                  label: const Text(AppString.deleteSelected),
                  onPressed:()=> DialogsBox.showDeleteAllDialog(context: context,onConfirm: (){
                    controller.deleteSelectedOrganization();
                  },onCancel: (){
                    controller.selectedIds.clear();
                  }, title: AppString.organizations, subtitle: '' ),
                ),
              ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showCreateOrganizationDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
  void showCreateOrganizationDialog({bool isEdit = false, Organization? org}) {
    final controller = Get.find<OrganizationController>();
    final nameController = TextEditingController(text: org?.name);
    final formKey = GlobalKey<FormState>();

    Get.dialog(
      AlertDialog(
        title: Text(isEdit ? AppString.editOrganization : AppString.newOrganization),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: nameController,
            validator: Validators.validateName,
            decoration: const InputDecoration(
              labelText: AppString.nameOrganization,
              border: OutlineInputBorder(),
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text(AppString.cancel)),
          ElevatedButton(
            child: const Text(AppString.save),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                isEdit
                    ? controller.updateOrganization(org!.id, nameController.text.trim())
                    : controller.addOrganization(nameController.text.trim());
                Get.back();
              }
            },
          )
        ],
      ),
    );
  }
}

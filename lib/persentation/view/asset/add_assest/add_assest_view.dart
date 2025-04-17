import 'package:assest_managment/domain/model/create_user/create_user_model.dart';
import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class AddAssetPage extends StatelessWidget {
  final bool isEdit;
  final int? assetId;

  AddAssetPage({super.key, this.isEdit = false, this.assetId});

  final controller = Get.find<AssetController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Asset" : "Add Asset")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextField(
                  controller.nameController,
                  label: "Asset Name",
                  validatorMsg: "Please enter asset name",
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller.uniqueIdController,
                  label: "Unique ID",
                  validatorMsg: "Please enter unique ID",
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller.brandController,
                  label: "Brand",
                  validatorMsg: "Please enter brand",
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller.modelController,
                  label: "Model",
                  validatorMsg: "Please enter model",
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller.serialNumberController,
                  label: "Serial Number",
                  validatorMsg: "Please enter serial number",
                ),
                const SizedBox(height: 10),

                Obx(() => DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  value: controller.selectedStatus.value,
                  items: controller.statusOptions
                      .map((status) => DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  ))
                      .toList(),
                  onChanged: (value) =>
                  controller.selectedStatus.value = value,
                  validator: (value) =>
                  value == null ? 'Please select a status' : null,
                )),
                const SizedBox(height: 10),

                Obx(() => DropdownButtonFormField<Branch>(
                  decoration: const InputDecoration(
                    labelText: 'Branch',
                    border: OutlineInputBorder(),
                  ),
                  value: controller.selectedBranch.value,
                  items: controller.branches
                      .map((branch) => DropdownMenuItem(
                    value: branch,
                    child: Text(branch.name),
                  ))
                      .toList(),
                  onChanged: controller.onBranchSelected,
                  validator: (value) =>
                  value == null ? 'Please select a branch' : null,
                )),
                const SizedBox(height: 10),

                Obx(() => DropdownButtonFormField<Department>(
                  decoration: const InputDecoration(
                    labelText: 'Department',
                    border: OutlineInputBorder(),
                  ),
                  value: controller.selectedDepartment.value,
                  items: controller.filteredDepartments
                      .map((dept) => DropdownMenuItem(
                    value: dept,
                    child: Text(dept.name),
                  ))
                      .toList(),
                  onChanged: (val) =>
                  controller.selectedDepartment.value = val,
                  validator: (value) =>
                  value == null ? 'Please select a department' : null,
                )),
                const SizedBox(height: 10),

                _buildTextField(
                  controller.descriptionController,
                  label: "Description",
                  maxLines: 3,
                  validatorMsg: "Please enter description",
                ),
                const SizedBox(height: 20),
                Obx(() => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  onPressed: () {
                    if (isEdit && assetId != null) {
                      controller.updateAsset(assetId!);
                    } else {
                      controller.addAsset();
                    }
                  },
                  child: Text(isEdit ? "Update Asset" : "Add Asset"),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, {
        required String label,
        required String validatorMsg,
        int maxLines = 1,
      }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) =>
      value == null || value.trim().isEmpty ? validatorMsg : null,
    );
  }
}

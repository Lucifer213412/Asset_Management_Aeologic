import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/domain/model/asset/asset_model.dart';
import 'package:assest_managment/domain/model/create_user/create_user_model.dart';
import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class AddAssetPage extends StatefulWidget {
  final bool isEdit;
  final AssetModel? asset;

  const AddAssetPage({super.key, this.isEdit = false, this.asset});

  @override
  State<AddAssetPage> createState() => _AddAssetPageState();
}

class _AddAssetPageState extends State<AddAssetPage> {
  late AssetController controller;
  @override
  void initState() {
    super.initState();
    controller = Get.find<AssetController>();

    // Handle editing scenario
    if (widget.asset != null && widget.isEdit == true) {
      controller.populateFieldsForEdit(widget.asset!);
    } else {
      controller.clearFormFields();
    }
  }
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? AppString.editAsset : AppString.addAsset),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(() => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle(AppString.assetInformation),
                const SizedBox(height: 12),
                CustomTextField( controller:   controller.nameController,label:  AppString.ucAssetName,validator: (val){ return
                  Validators.validateInput(val, AppString.lcAssetName, 10);
                }),
                const SizedBox(height: 12),
                CustomTextField(controller:controller.uniqueIdController,label:  AppString.ucUniqueId, validator: (val){ return
                  Validators.validateInput(val, AppString.lcUniqueId, 10);
                },),
                const SizedBox(height: 12),
                CustomTextField(controller:controller.brandController,label:  AppString.ucBrand, validator: (val){ return
                  Validators.validateInput(val, AppString.lcBrand, 10);
                },),
                const SizedBox(height: 12),
                CustomTextField(controller:controller.modelController,label:  AppString.ucModel, validator: (val){ return
                  Validators.validateInput(val, AppString.lcModel, 10);
                },),
              //
                const SizedBox(height: 12),
                CustomTextField(controller:controller.serialNumberController,label:  AppString.ucSerialNumber, validator: (val){ return
                  Validators.validateInput(val, AppString.lcSerialNumber, 10);
                },),
              //  _buildTextInput(controller.serialNumberController, "Serial Number", "Please enter serial number"),
                const SizedBox(height: 24),

                _buildSectionTitle(AppString.assignment),
                const SizedBox(height: 12),
                _buildDropdown<String>(
                  label: AppString.status,
                  value: controller.selectedStatus.value,
                  items: controller.statusOptions,
                  onChanged: (val) => controller.selectedStatus.value = val,
                  validatorMessage: AppString.pleaseSelectStatus,
                ),
                const SizedBox(height: 12),
                _buildDropdown<Branch>(
                  label: AppString.branch,
                  value: controller.selectedBranch.value,
                  items: controller.branches,
                  display: (branch) => branch.name,
                  onChanged: controller.onBranchSelected,
                  validatorMessage: AppString.pleaseSelectBranch,
                ),
                const SizedBox(height: 12),
                _buildDropdown<Department>(
                  label: AppString.department,
                  value: controller.selectedDepartment.value,
                  items: controller.filteredDepartments,
                  display: (dept) => dept.name,
                  onChanged: (val) => controller.selectedDepartment.value = val,
                  validatorMessage: AppString.pleaseSelectDepartment,
                ),
                const SizedBox(height: 24),
                CustomTextField(controller:controller.descriptionController,label:  AppString.description,validator: (val){
                  Validators.validateInput(val, AppString.description, 10);
                } , maxLines: 3),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        widget.isEdit ? controller.updateAsset(widget.asset!.id) : controller.addAsset();
                      }
                    },
                    icon: Icon(widget.isEdit ? Icons.update : Icons.add),
                    label: Text(widget.isEdit ? "Update Asset" : "Add Asset"),
                  ),
                )
              ],
            ),
          ),
        )),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueAccent),
    );
  }

  Widget _buildTextInput(
      TextEditingController controller,
      String label,
      String validatorMsg, {
        int maxLines = 1,
      }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) => (value == null || value.trim().isEmpty) ? validatorMsg : null,
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    String Function(T)? display,
    required void Function(T?)? onChanged,
    required String validatorMessage,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      isExpanded: true,
      isDense: true,
      decoration: InputDecoration(  filled: true,
        fillColor: Colors.blue.shade50,
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(display != null ? display(item) : item.toString()),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (val) => val == null ? validatorMessage : null,
    );
  }
}
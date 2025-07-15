import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/asset/standard_asset_request/standard_asset_request_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/persentation/view/asset/widget/custom_text_field.dart';

import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';



class AddAssetPage extends StatefulWidget {
  final bool isEdit;
  final AssetListData? asset;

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
    controller.clearFormFields();

    if (widget.asset != null && widget.isEdit) {
      final orgId = widget.asset?.company?.id ?? '';
      if (orgId.isNotEmpty) {
        Future.microtask(() async {
          // ✅ Ensure organization is fetched by ID and assigned
          final orgResponse = await controller.fetchOrganizationById(orgId);
          if (orgResponse != null) {
            final org = orgResponse.data.result;
            controller.selectedOrganization.value = org;
          }

          await controller.fetchBranchByOrgId(orgId);

          final branchId = widget.asset?.branch?.id ?? '';
          if (branchId.isNotEmpty) {
            await controller.fetchDepartmentByBranchId(branchId);
          }

          controller.populateFieldsForEdit(widget.asset!);
        });
      } else {
        controller.populateFieldsForEdit(widget.asset!);
      }
    } else {
      // Non-edit mode
      Future.microtask(() async {
        final orgId = await SharedPreference.getUserOrganizationId();
        if (orgId != null && orgId.isNotEmpty) {
          final orgResponse = await controller.fetchOrganizationById(orgId);
          if (orgResponse != null) {
            final org = orgResponse.data.result;
            controller.selectedOrganization.value = org;
            await controller.fetchBranchByOrgId(org.id);
          }
        }
      });
    }
  }


  // @override
  // void initState() {
  //   super.initState();
  //   controller = Get.find<AssetController>();
  //
  //   // Always clear form first
  //   controller.clearFormFields();
  //
  //   if (widget.asset != null && widget.isEdit) {
  //     final orgId = widget.asset?.company?.id ?? '';
  //     if (orgId.isNotEmpty) {
  //       Future.microtask(() async {
  //         await controller.fetchBranchByOrgId(orgId); // Wait for branches
  //
  //         final branchId = widget.asset?.branch?.id ?? '';
  //         if (branchId.isNotEmpty) {
  //           await controller.fetchDepartmentByBranchId(branchId); // Wait for departments
  //         }
  //
  //         // Now safely populate fields
  //         controller.populateFieldsForEdit(widget.asset!);
  //       });
  //     } else {
  //       controller.populateFieldsForEdit(widget.asset!); // fallback
  //     }
  //   }
  // }

  // void initState() {
  //   super.initState();
  //   controller = Get.find<AssetController>();
  //
  //   final orgId = controller.selectedOrganization.value?.id ?? "";
  //   if (orgId.isNotEmpty && controller.branchList.isEmpty) {
  //     Future.microtask(() => controller.fetchBranchByOrgId(orgId));
  //   }
  //
  //
  //   // Handle editing scenario
  //   if (widget.asset != null && widget.isEdit == true) {
  //     controller.populateFieldsForEdit(widget.asset!);
  //   } else {
  //     controller.clearFormFields();
  //   }
  // }
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? AppString.editAsset : AppString.addAsset),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(() => controller.isLoading.value
            ?  Center(child:  Helper.platformProgressWidget())
            : Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Dimensions.px20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // _buildSectionTitle(AppString.assetInformation),
                // SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.ucAssetName),
                Obx(() => CustomTextField(
                  controller: controller.nameController,
                  //label: AppString.ucAssetName,
                  errorText: controller.nameError.value.isEmpty ? null : controller.nameError.value,
                  onChanged: (val) {
                    controller.isNameDirty.value = true;
                    controller.nameError.value = Validators.validateInput(val, AppString.lcAssetName, 3) ?? '';
                  },
                  validator: (val) => Validators.validateInput(val, AppString.lcAssetName, 3),
                )),
                // CustomTextField( controller:   controller.nameController,label:  AppString.ucAssetName,validator: (val){ return
                //   Validators.validateInput(val, AppString.lcAssetName, 3);
                // }),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.ucUniqueId),
                Obx(() => CustomTextField(
                  controller: controller.uniqueIdController,
                  //label: AppString.ucUniqueId,
                  errorText: controller.uniqueIdError.value.isEmpty ? null : controller.uniqueIdError.value,
                  onChanged: (val) {
                    controller.isUniqueIdDirty.value = true;
                    controller.uniqueIdError.value = Validators.validateInput(val, AppString.lcUniqueId, 3) ?? '';
                  },
                  validator: (val) => Validators.validateInput(val, AppString.lcUniqueId, 3),
                )),
                // CustomTextField(controller:controller.uniqueIdController,label:  AppString.ucUniqueId, validator: (val){ return
                //   Validators.validateInput(val, AppString.lcUniqueId, 3);
                // },),
                 SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.ucBrand),
                Obx(() => CustomTextField(
                  controller: controller.brandController,
                  //label: AppString.ucBrand,
                  errorText: controller.brandError.value.isEmpty ? null : controller.brandError.value,
                  onChanged: (val) {
                    controller.isBrandDirty.value = true;
                    controller.brandError.value = Validators.validateInput(val, AppString.lcBrand, 3) ?? '';
                  },
                  validator: (val) => Validators.validateInput(val, AppString.lcBrand, 3),
                )),
                // CustomTextField(controller:controller.brandController,label:  AppString.ucBrand, validator: (val){ return
                //   Validators.validateInput(val, AppString.lcBrand, 3);
                // },),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.ucModel),
                Obx(() => CustomTextField(
                  controller: controller.modelController,
                  //label: AppString.ucModel,
                  errorText: controller.modelError.value.isEmpty ? null : controller.modelError.value,
                  onChanged: (val) {
                    controller.isModelDirty.value = true;
                    controller.modelError.value = Validators.validateInput(val, AppString.lcModel, 3) ?? '';
                  },
                  validator: (val) => Validators.validateInput(val, AppString.lcModel, 3),
                )),
                // CustomTextField(controller:controller.modelController,label:  AppString.ucModel, validator: (val){ return
                //   Validators.validateInput(val, AppString.lcModel, 3);
                // },),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.ucSerialNumber),
                Obx(() => CustomTextField(
                  controller: controller.serialNumberController,
                  //label: AppString.ucSerialNumber,
                  errorText: controller.serialNumberError.value.isEmpty ? null : controller.serialNumberError.value,
                  onChanged: (val) {
                    controller.isSerialDirty.value = true;
                    controller.serialNumberError.value = Validators.validateInput(val, AppString.lcSerialNumber, 3) ?? '';
                  },
                  validator: (val) => Validators.validateInput(val, AppString.lcSerialNumber, 3),
                )),
                // CustomTextField(controller:controller.serialNumberController,label:  AppString.ucSerialNumber, validator: (val){ return
                //   Validators.validateInput(val, AppString.lcSerialNumber, 3);
                // },),
              //  _buildTextInput(controller.serialNumberController, "Serial Number", "Please enter serial number"),
                SizedBox(height: Dimensions.px12.h),

                // _buildSectionTitle(AppString.assignment),
                // SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.status),
                _buildDropdown<String>(
                  //label: AppString.status,
                  value: controller.selectedStatus.value,
                  items: controller.statusOptions,
                  onChanged: (val) => controller.selectedStatus.value = val,
                  validatorMessage: AppString.pleaseSelectStatus,
                  hintText: 'Select Status',
                ),
                // SizedBox(height: Dimensions.px12.h),
                // TextFormField(
                //   enabled: false,
                //   initialValue: controller.selectedOrganization.value?.organizationName ?? "Organization",
                //   decoration: const InputDecoration(
                //     labelText: AppString.organization,
                //     border: OutlineInputBorder(),
                //   ),
                // ),

                // _buildDropdown<OrganizationResult>(
                //   label: AppString.selectOrganization,
                //   value: controller.selectedOrganization.value,
                //   items: controller.organizationList,
                //   display: (org) => org.organizationName ?? 'No Data',
                //   onChanged: controller.onOrganizationSelected,
                //   validatorMessage: AppString.pleaseSelectOrganization,
                // ),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.branch),
                _buildDropdown<BranchByOrg>(
                  //label: AppString.branch,
                  value: controller.selectedBranch.value,
                  items: controller.branchList,
                  display: (branch) => branch.branchName  ?? 'No Data',
                  onChanged: controller.onBranchSelected,
                  validatorMessage: AppString.pleaseSelectBranch,
                  hintText: 'Select Branch',
                ),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.department),
                _buildDropdown<DepartmentsByBranch>(
                  //label: AppString.department,
                  value: controller.selectedDepartment.value,
                  items: controller.departmentList,
                  display: (dept) => dept.departmentName ?? "No Data",
                  onChanged: (val) => controller.selectedDepartment.value = val,
                  validatorMessage: AppString.pleaseSelectDepartment,
                  hintText: 'Select Department',
                ),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.description),
                Obx(() => CustomTextField(
                  controller: controller.descriptionController,
                  //label: AppString.description,
                  maxLines: 3,
                  errorText: controller.descriptionError.value.isEmpty ? null : controller.descriptionError.value,
                  onChanged: (val) {
                    controller.isDescriptionDirty.value = true;
                    controller.descriptionError.value = Validators.validateInput(val, AppString.description, 3) ?? '';
                  },
                  validator: (val) => Validators.validateInput(val, AppString.description, 3),
                )),
                // CustomTextField(controller:controller.descriptionController,label:  AppString.description,validator: (val){ return
                //   Validators.validateInput(val, AppString.description, 3);
                // } , maxLines: 3),
                SizedBox(height: Dimensions.px30.h),

                SizedBox(
                  width: double.infinity,
                  height: Dimensions.px50.h,
                  // child: ElevatedButton.icon(
                  //   onPressed: () {
                  //     if (controller.formKey.currentState!.validate()) {
                  //       widget.isEdit ? controller.updateAsset(int.parse(widget.asset?.id ?? '0')) : controller.createAsset();
                  //     }
                  //   },
                  //   icon: Icon(widget.isEdit ? Icons.update : Icons.add),
                  //   label: Text(widget.isEdit ? AppString.editAsset : AppString.addAsset),
                  //
                  // ),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      final isValid = controller.formKey.currentState?.validate() ?? false;

                      if (!isValid) return;
                      // if (!controller.formKey.currentState!.validate()) return;

                      final request = StandardAssetRequest(
                        assetName: controller.nameController.text.trim(),
                        uniqueId: controller.uniqueIdController.text.trim(),
                        brand: controller.brandController.text.trim(),
                        model: controller.modelController.text.trim(),
                        serialNumber: controller.serialNumberController.text.trim(),
                        status: controller.selectedStatus.value,
                        description: controller.descriptionController.text.trim(),
                        branchId: controller.selectedBranch.value?.id,
                        departmentId: controller.selectedDepartment.value?.id,
                        companyId: controller.selectedOrganization.value?.id,
                      );

                      if (widget.isEdit && widget.asset?.id != null) {
                        controller.updateAsset(widget.asset!.id!, request);
                      } else {
                        controller.createAsset();
                      }
                    },

                    // onPressed: () {
                    //   // if (controller.formKey.currentState!.validate()) {
                    //
                    //     if (widget.isEdit && widget.asset?.id != null) {
                    //       final StandardAssetRequest request = StandardAssetRequest(
                    //         assetName: controller.nameController.text.trim(),
                    //         uniqueId: controller.uniqueIdController.text.trim(),
                    //         brand: controller.brandController.text.trim(),
                    //         model: controller.modelController.text.trim(),
                    //         serialNumber: controller.serialNumberController.text.trim(),
                    //         status: controller.selectedStatus.value,
                    //         description: controller.descriptionController.text.trim(),
                    //         branchId: controller.selectedBranch.value?.id,
                    //         departmentId: controller.selectedDepartment.value?.id,
                    //         companyId: controller.selectedOrganization.value?.id,
                    //       );
                    //       controller.updateAsset(widget.asset!.id!, request);
                    //     } else {
                    //       controller.createAsset();
                    //     }
                    //   },
                    // },
                    //icon: Icon(widget.isEdit ? Icons.update : Icons.add),
                    label: Text(widget.isEdit ? AppString.update : AppString.save, style: const TextStyle(color: Colors.white),),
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
      style: TextStyle(fontSize: Dimensions.px16.sp, fontWeight: FontWeight.bold, color: Colors.blueAccent),
    );
  }

  // Widget _buildTextInput(
  //     TextEditingController controller,
  //     String label,
  //     String validatorMsg, {
  //       int maxLines = 1,
  //     }) {
  //   return TextFormField(
  //     controller: controller,
  //     maxLines: maxLines,
  //     decoration: InputDecoration(
  //       labelText: label,
  //       border: const OutlineInputBorder(),
  //     ),
  //     validator: (value) => (value == null || value.trim().isEmpty) ? validatorMsg : null,
  //   );
  // }

  Widget _buildDropdown<T>({
        required T? value,
    required List<T> items,
    String Function(T)? display,
    required void Function(T?)? onChanged,
    required String validatorMessage,
    String hintText = 'Select',
  }) {
    return DropdownButtonFormField<T>(
      value: items.contains(value) ? value : null,
      //value: value,
      isExpanded: true,
      isDense: true,
      decoration: InputDecoration(  filled: true,
        fillColor: Colors.blue.shade50,
        border: const OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      hint: Text(hintText),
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
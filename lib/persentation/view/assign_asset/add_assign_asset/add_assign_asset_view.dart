// import 'package:assest_managment/persentation/view/assign_asset/widget/custom_text_field.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/constants/validators.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/persentation/view_model/assign_asset_controller/assign_asset_controller.dart';
//
// class AddAssignAssetPage extends StatefulWidget {
//   final bool isEdit;
//   final String? assignmentId;
//
//   const AddAssignAssetPage({super.key, this.isEdit = false, this.assignmentId});
//
//   @override
//   State<AddAssignAssetPage> createState() => _AddAssignAssetPageState();
// }
//
// class _AddAssignAssetPageState extends State<AddAssignAssetPage> {
//   late AssignAssetController controller;
//
//   @override
//   void initState() {
//     super.initState();
//     controller = Get.find<AssignAssetController>();
//     controller.clearForm();
//
//     if (widget.isEdit && widget.assignmentId != null) {
//       final assignment = controller.assignAssetList.firstWhereOrNull(
//             (a) => a.id == widget.assignmentId,
//       );
//       if (assignment != null) {
//         controller.loadAssignmentForEdit(assignment);
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.isEdit ? AppString.editAssignAsset : AppString.assignAsset),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Obx(
//               () => controller.isLoading.value
//               ? Center(child: Helper.platformProgressWidget())
//               : Form(
//             key: controller.formKey,
//             child: SingleChildScrollView(
//               padding: EdgeInsets.all(Dimensions.px20.r),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildSectionTitle(AppString.branch),
//                   _buildDropdown(
//                     value: controller.selectedBranch.value,
//                     items: controller.branchList,
//                     display: (u) => u.branch?.branchName ?? '-',
//                     onChanged: controller.onBranchSelected,
//                     validatorMessage: AppString.pleaseSelectBranch,
//                     hintText: 'Select Branch',
//                   ),
//                   SizedBox(height: Dimensions.px12.h),
//                   _buildSectionTitle(AppString.userName),
//                   _buildDropdown(
//                     value: controller.selectedUser.value,
//                     items: controller.userList,
//                     display: (u) => u.userName ?? '-',
//                     onChanged: controller.onUserSelected,
//                     validatorMessage: AppString.pleaseSelectUser,
//                     hintText: 'Select User',
//                   ),
//                   SizedBox(height: Dimensions.px12.h),
//                   _buildSectionTitle(AppString.ucAsset),
//                   _buildDropdown(
//                     value: controller.selectedAsset.value,
//                     items: controller.assetList,
//                     display: (a) => a.assetName ?? '-',
//                     onChanged: controller.onAssetSelected,
//                     validatorMessage: AppString.pleaseSelectAsset,
//                     hintText: 'Select Asset',
//                   ),
//                   SizedBox(height: Dimensions.px12.h),
//                   _buildSectionTitle(AppString.department),
//                   CustomAssignAssetTextField(
//                     controller: controller.departmentIdController,
//                     readOnly: true,
//                     hintText: 'Auto-filled from asset',
//                   ),
//                   SizedBox(height: Dimensions.px30.h),
//                   SizedBox(
//                     width: double.infinity,
//                     height: Dimensions.px50.h,
//                     child: ElevatedButton.icon(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue,
//                       ),
//                       onPressed: () {
//                         final isValid = controller.formKey.currentState?.validate() ?? false;
//                         if (!isValid) return;
//
//                         if (widget.isEdit && widget.assignmentId != null) {
//                           controller.updateAssignAsset(widget.assignmentId!);
//                         } else {
//                           controller.createAssignAsset();
//                         }
//                       },
//                       //icon: Icon(widget.isEdit ? Icons.update : Icons.add, color: Colors.blue,),
//                       label: Text(
//                         widget.isEdit ? AppString.update : AppString.assign,
//                         style: const TextStyle(color: Colors.white),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(fontSize: Dimensions.px16.sp, fontWeight: FontWeight.bold, color: Colors.blueAccent),
//     );
//   }
//
//   Widget _buildDropdown<T>({
//     required T? value,
//     required List<T> items,
//     required String Function(T) display,
//     required void Function(T?)? onChanged,
//     required String validatorMessage,
//     String hintText = 'Select',
//   }) {
//     return DropdownButtonFormField<T>(
//       value: items.contains(value) ? value : null,
//       isExpanded: true,
//       isDense: true,
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: Colors.blue.shade50,
//         border: const OutlineInputBorder(),
//         focusedBorder: OutlineInputBorder(
//           borderSide: const BorderSide(color: Colors.blue, width: 2),
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       hint: Text(hintText),
//       items: items.map((item) {
//         return DropdownMenuItem<T>(
//           value: item,
//           child: Text(display(item)),
//         );
//       }).toList(),
//       onChanged: onChanged,
//       validator: (val) => val == null ? validatorMessage : null,
//     );
//   }
// }

import 'package:assest_managment/domain/model/branch/getBranch/branch_by_id_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/persentation/view_model/assign_asset_controller/assign_asset_controller.dart';
import 'package:assest_managment/persentation/view/assign_asset/widget/custom_text_field.dart';
import 'package:assest_managment/core/utils/helper.dart';

class AddAssignAssetPage extends StatefulWidget {
  final bool isEdit;
  final String? assignmentId;

  const AddAssignAssetPage({super.key, this.isEdit = false, this.assignmentId});

  @override
  State<AddAssignAssetPage> createState() => _AddAssignAssetPageState();
}

class _AddAssignAssetPageState extends State<AddAssignAssetPage> {
  late AssignAssetController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<AssignAssetController>();
    controller.clearForm();

    if (widget.isEdit && widget.assignmentId != null) {
      final assignment = controller.assignAssetList.firstWhereOrNull(
            (a) => a.id == widget.assignmentId,
      );
      if (assignment != null) {
        controller.loadAssignmentForEdit(assignment);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? AppString.editAssignAsset : AppString.assignAsset),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(
              () => controller.isLoading.value
              ? Center(child: Helper.platformProgressWidget())
              : Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(Dimensions.px20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(AppString.branch),
                  _buildDropdown<BranchDetails>(
                    value: controller.selectedBranchDetails.value,
                    items: controller.branchListFiltered, // must be List<BranchDetails>
                    display: (branch) => branch.branchName ?? 'No Name',
                    onChanged: (selected) {
                      controller.selectedBranchDetails.value = selected;
                      controller.selectedBranchId.value = selected?.id ?? '';

                      // Also load departments for this branch
                      if (controller.selectedBranchId.isNotEmpty) {
                        controller.fetchDepartmentsByBranch(controller.selectedBranchId.value);
                      }
                    },
                    validatorMessage: AppString.pleaseSelectBranch,
                    hintText: 'Select Branch',
                  ),

                  // _buildDropdown(
                  //   value: controller.selectedBranch.value,
                  //   items: controller.branchList,
                  //   display: (b) => b.branch?.branchName ?? '-',
                  //   onChanged: controller.onBranchSelected,
                  //   validatorMessage: AppString.pleaseSelectBranch,
                  //   hintText: 'Select Branch',
                  // ),
                  SizedBox(height: Dimensions.px12.h),

                  _buildSectionTitle(AppString.department),
                  _buildDropdown(
                    value: controller.selectedDepartment.value,
                    items: controller.departmentList,
                    display: (d) => d.departmentName ?? '-',
                    onChanged: controller.onDepartmentSelected,
                    validatorMessage: AppString.pleaseSelectDepartment,
                    hintText: 'Select Department',
                  ),
                  SizedBox(height: Dimensions.px12.h),

                  _buildSectionTitle(AppString.ucAsset),
                  _buildDropdown(
                    value: controller.selectedAsset.value,
                    items: controller.assetList,
                    display: (a) => a.assetName ?? '-',
                    onChanged: controller.onAssetSelected,
                    validatorMessage: AppString.pleaseSelectAsset,
                    hintText: 'Select Asset',
                  ),
                  SizedBox(height: Dimensions.px12.h),

                  _buildSectionTitle(AppString.userName),
                  _buildDropdown(
                    value: controller.selectedUser.value,
                    items: controller.userList,
                    display: (u) => u.userName ?? '-',
                    onChanged: controller.onUserSelected,
                    validatorMessage: AppString.pleaseSelectUser,
                    hintText: 'Select User',
                  ),
                  SizedBox(height: Dimensions.px30.h),

                  SizedBox(
                    width: double.infinity,
                    height: Dimensions.px50.h,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      onPressed: () {
                        final isValid = controller.formKey.currentState?.validate() ?? false;
                        if (!isValid) return;

                        if (widget.isEdit && widget.assignmentId != null) {
                          controller.updateAssignAsset(widget.assignmentId!);
                        } else {
                          controller.createAssignAsset();
                        }
                      },
                      icon: Icon(widget.isEdit ? Icons.update : Icons.add, color: Colors.white),
                      label: Text(
                        widget.isEdit ? AppString.update : AppString.assign,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: Dimensions.px16.sp, fontWeight: FontWeight.bold, color: Colors.blueAccent),
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required List<T> items,
    required String Function(T) display,
    required void Function(T?)? onChanged,
    required String validatorMessage,
    String hintText = 'Select',
  }) {
    return DropdownButtonFormField<T>(
      value: items.contains(value) ? value : null,
      isExpanded: true,
      isDense: true,
      decoration: InputDecoration(
        filled: true,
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
          child: Text(display(item)),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (val) => val == null ? validatorMessage : null,
    );
  }
}

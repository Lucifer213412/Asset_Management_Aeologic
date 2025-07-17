// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
// import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
// import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
// import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
// import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
// import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
//
// // class DepartmentFormDialog extends StatelessWidget {
// //   final bool isEdit;
// //   final Department? department;
// //
// //   const DepartmentFormDialog({super.key, this.isEdit = false, this.department});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final orgController = Get.put(OrganizationController());
// //     final branchController = Get.put(BranchController());
// //     final deptController = Get.put(DepartmentController());
// //
// //     final nameCtrl = TextEditingController(text: department?.name ?? '');
// //     final selectedOrg = RxnInt();
// //     final selectedBranch = RxnInt();
// //
// //     return FutureBuilder(
// //       future: () async {
// //         if (!isEdit) {
// //           await orgController.fetchData();
// //           if (orgController.organizationList.isNotEmpty) {
// //             selectedOrg.value = orgController.organizationList.first.id;
// //             branchController.selectedOrgId.value = selectedOrg.value;
// //             await branchController.fetchBranches(useFilters: true);
// //           }
// //         } else {
// //           selectedBranch.value = department?.branchId;
// //         }
// //       }(),
// //       builder: (context, snapshot) {
// //         return AlertDialog(
// //           title: Text(isEdit ? AppString.editDepartment : AppString.newDepartment),
// //           content: SingleChildScrollView(
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 TextField(
// //                   controller: nameCtrl,
// //                   decoration: const InputDecoration(labelText: AppString.nameDepartment),
// //                 ),
// //                 const SizedBox(height: 10),
// //
// //                 if (!isEdit) ...[
// //                   Obx(() => DropdownButtonFormField<int>(
// //                     value: selectedOrg.value,
// //                     decoration: const InputDecoration(labelText: AppString.selectOrganization),
// //                     items: orgController.organizationList.map((org) {
// //                       return DropdownMenuItem(
// //                         value: org.id,
// //                         child: Text(org.name),
// //                       );
// //                     }).toList(),
// //                     onChanged: (val) async {
// //                       selectedOrg.value = val;
// //                       selectedBranch.value = null;
// //                       branchController.selectedOrgId.value = val;
// //                       await branchController.fetchBranches(useFilters: true);
// //                     },
// //                   )),
// //                   const SizedBox(height: 10),
// //
// //                   Obx(() {
// //                     if (branchController.isLoading.value) {
// //                       return const Center(child: CircularProgressIndicator());
// //                     }
// //
// //                     if (branchController.filteredBranches.isEmpty) {
// //                       return const Text(AppString.noBranches, style: TextStyle(color: Colors.red));
// //                     }
// //
// //                     return DropdownButtonFormField<int>(
// //                       value: selectedBranch.value,
// //                       decoration: const InputDecoration(labelText: AppString.selectBranch),
// //                       items: branchController.filteredBranches.map((branch) {
// //                         return DropdownMenuItem(
// //                           value: branch.id,
// //                           child: Text(branch.name),
// //                         );
// //                       }).toList(),
// //                       onChanged: (val) => selectedBranch.value = val,
// //                     );
// //                   }),
// //                 ],
// //               ],
// //             ),
// //           ),
// //           actions: [
// //             TextButton(onPressed: () => Get.back(), child: const Text(AppString.cancel)),
// //             ElevatedButton(
// //               onPressed: () async {
// //                 if (nameCtrl.text.trim().isEmpty) {
// //                   Get.snackbar(AppString.error, AppString.requiredNameDepartment);
// //                   return;
// //                 }
// //
// //                 if (!isEdit) {
// //                   if (selectedOrg.value == null || selectedBranch.value == null) {
// //                     Get.snackbar(AppString.error, AppString.requiredOrganizationBranch);
// //                     return;
// //                   }
// //                   Get.back();
// //                   await deptController.addDepartment(
// //                     nameCtrl.text.trim(),
// //                     selectedBranch.value!,
// //                   );
// //                 } else {
// //                   Get.back();
// //                   await deptController.editDepartment(
// //                     department!.id,
// //                     nameCtrl.text.trim(),
// //                   );
// //                 }
// //
// //               },
// //               child: Text(isEdit ? AppString.update : AppString.create),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }
// // }
//
// class DepartmentFormDialog extends StatefulWidget {
//   final bool isEdit;
//   final DepartmentData? department;
//
//   const DepartmentFormDialog({super.key, this.isEdit = false, this.department});
//
//   @override
//   State<DepartmentFormDialog> createState() => _DepartmentFormDialogState();
// }
//
// class _DepartmentFormDialogState extends State<DepartmentFormDialog> {
//   final orgController = Get.put(OrganizationController());
//   final branchController = Get.put(BranchController());
//   final deptController = Get.put(DepartmentController());
//
//   final nameCtrl = TextEditingController();
//   final selectedOrg = RxnString();
//   final selectedBranch = RxnString();
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeData();
//   }
//
//   Future<void> _initializeData() async {
//     if (widget.isEdit) {
//       nameCtrl.text = widget.department?.departmentName ?? '';
//       selectedBranch.value = widget.department?.branch?.id;
//     } else {
//       await orgController.getAllOrganizations();
//
//       if (orgController.organizationList.isNotEmpty) {
//         selectedOrg.value = orgController.organizationList.first.id;
//         branchController.selectedOrgId.value = selectedOrg.value;
//         await branchController.getBranchListByOrgID(  branchController.selectedOrgId.value ?? "");
//     }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(widget.isEdit ? AppString.editDepartment : AppString.newDepartment),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CustomTextField(
//               controller: nameCtrl,
//               label: AppString.nameDepartment,
//             ),
//             SizedBox(height: Dimensions.px12.h),
//
//             if (!widget.isEdit) ...[
//               Obx(() {
//                 if (orgController.isLoading.value) {
//                   return Center(child: Helper.platformProgressWidget());
//                 }
//
//                 if (orgController.organizationList.isEmpty) {
//                   return const Text(
//                     AppString.noOrganization,
//                     style: TextStyle(color: Colors.red),
//                   );
//                 }
//
//                 return DropdownButtonFormField<String>(
//                   value: (selectedOrg.value ?? '').isEmpty ? null : selectedOrg.value,
//                   isExpanded: true,
//                   decoration: InputDecoration(
//                     labelText: AppString.selectOrganization,
//                     filled: true,
//                     fillColor: Colors.blue.shade50,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.blue.shade50),
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                   ),
//
//                   // decoration: const InputDecoration(
//                   //   labelText: AppString.selectOrganization,
//                   //   border: OutlineInputBorder(), // ✅ Boxed dropdown
//                   // ),
//                   items: orgController.organizationList.map((org) {
//                     return DropdownMenuItem<String>(
//                       value: org.id,
//                       child: Text(org.organizationName ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) async {
//                     selectedOrg.value = val;
//                     selectedBranch.value = null;
//                     branchController.selectedOrgId.value = val;
//                     await branchController.getBranchListByOrgID(branchController.selectedOrgId.value ?? '');
//                   },
//                   validator: (val) => val == null ? AppString.pleaseSelectOrganization : null,
//                 );
//               }),
//
//               // Obx(() {
//               //   if (orgController.isLoading.value) {
//               //     return Center(child: Helper.platformProgressWidget());
//               //   }
//               //
//               //   if (orgController.organizationList.isEmpty) {
//               //     return const Text(
//               //       AppString.noOrganization,
//               //       style: TextStyle(color: Colors.red),
//               //     );
//               //   }
//               //
//               //   return DropdownButtonFormField<String>(
//               //     value: (selectedOrg.value ?? '').isEmpty ? null : selectedOrg.value,
//               //     decoration: const InputDecoration(
//               //       labelText: AppString.selectOrganization,
//               //     ),
//               //     items: orgController.organizationList
//               //         .map((org) => DropdownMenuItem<String>(
//               //       value: org.id,
//               //       child: Text(org.organizationName ?? ''),
//               //     ))
//               //         .toList(),
//               //     onChanged: (val) async {
//               //       selectedOrg.value = val;
//               //       selectedBranch.value = null;
//               //       branchController.selectedOrgId.value = val;
//               //       await branchController.getBranchListByOrgID(  branchController.selectedOrgId.value ?? '');
//               //     },
//               //   );
//               // }),
//
//               SizedBox(height: Dimensions.px12.h),
//               Obx(() {
//                 if (branchController.isLoading.value && orgController.organizationList.isNotEmpty) {
//                   return Center(child: Helper.platformProgressWidget());
//                 }
//
//                 if (branchController.branchListByOrgId.isEmpty &&
//                     orgController.organizationList.isNotEmpty &&
//                     selectedOrg.value != null) {
//                   return const Text(
//                     AppString.noBranches,
//                     style: TextStyle(color: Colors.red),
//                   );
//                 }
//
//                 return DropdownButtonFormField<String>(
//                   value: selectedBranch.value,
//                   isExpanded: true,
//                   decoration: InputDecoration(
//                     labelText: AppString.selectBranch,
//                     filled: true,
//                     fillColor: Colors.blue.shade50,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                   ),
//
//                   // decoration: const InputDecoration(
//                   //   labelText: AppString.selectBranch,
//                   //   border: OutlineInputBorder(), // ✅ Boxed dropdown
//                   // ),
//                   items: branchController.branchListByOrgId.map((branch) {
//                     return DropdownMenuItem<String>(
//                       value: branch.id.toString(),
//                       child: Text(branch.branchName ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) => selectedBranch.value = val,
//                   validator: (val) => val == null ? AppString.pleaseSelectBranch : null,
//                 );
//               }),
//
//               // Obx(() {
//               //
//               //   if (branchController.isLoading.value && orgController.organizationList.isNotEmpty) {
//               //     return  Center(child: Helper.platformProgressWidget());
//               //   }
//               //   if (branchController.branchListByOrgId.isEmpty && orgController.organizationList.isNotEmpty && selectedOrg.value != null) {
//               //     return const Text(
//               //       AppString.noBranches,
//               //       style: TextStyle(color: Colors.red),
//               //     );
//               //   }
//               //   return (orgController.organizationList.isEmpty) ? const SizedBox(): DropdownButtonFormField<String>(
//               //     value: selectedBranch.value,
//               //     decoration: const InputDecoration(
//               //       labelText: AppString.selectBranch,
//               //     ),
//               //     items: branchController.branchListByOrgId.map((branch) {
//               //       return DropdownMenuItem<String>(
//               //         value: branch.id.toString(),
//               //         child: Text(branch.branchName ?? ''),
//               //       );
//               //     }).toList(),
//               //     onChanged: (val) => selectedBranch.value = val,
//               //   );
//               // }),
//             ],
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(
//           onPressed: () => Get.back(),
//           child: Text(
//             AppString.cancel,
//             style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.grey),
//           ),
//         ),
//         ElevatedButton(
//           onPressed: _submit,
//           child: Text(widget.isEdit ? AppString.update : AppString.create),
//         ),
//       ],
//     );
//   }
//
//   Future<void> _submit() async {
//     final name = nameCtrl.text.trim();
//
//     if (name.isEmpty) {
//       Get.snackbar(AppString.error, AppString.requiredNameDepartment);
//       return;
//     }
//
//     if (!widget.isEdit && (selectedOrg.value == null || selectedBranch.value == null)) {
//       Get.snackbar(AppString.error, AppString.requiredOrganizationBranch);
//       return;
//     }
//
//     final request = UpdateDepartmentRequest(departmentName: name);
//
//     if (widget.isEdit) {
//       await deptController.updateDepartment(widget.department!.id ?? '', request);
//     } else {
//       await deptController.addDepartment(
//           nameCtrl.text.trim(), (selectedBranch.value ?? '0')
//       );
//     }
//     Get.back();
//     nameCtrl.clear();
//   }
//
// }
//
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DepartmentFormDialog extends StatefulWidget {
  final bool isEdit;
  final DepartmentData? department;

  const DepartmentFormDialog({super.key, this.isEdit = false, this.department});


  // Future<void> loadInitialData() async {
  //   if (!isEdit) {
  //     final orgId = await SharedPreference.getOrganizationId();
  //     Get.put(BranchController()).selectedOrgId.value = orgId;
  //     await Get.put(BranchController()).getBranchListByOrgID(orgId ?? '');
  //   }
  // }

  @override
  State<DepartmentFormDialog> createState() => _DepartmentFormDialogState();
}

class _DepartmentFormDialogState extends State<DepartmentFormDialog> {
  final branchController = Get.put(BranchController());
  final deptController = Get.put(DepartmentController());

  final nameCtrl = TextEditingController();
  final selectedOrg = RxnString();
  final selectedBranch = RxnString();

  final _formKey = GlobalKey<FormState>();

  final RxString nameError = ''.obs;



  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    if (widget.isEdit) {
      nameCtrl.text = widget.department?.departmentName ?? '';
      selectedBranch.value = widget.department?.branch?.id;
    } else {
      final orgId = SharedPreference.getOrganizationId();
      selectedOrg.value = orgId;
      branchController.selectedOrgId.value = orgId;
      await branchController.getBranchListByOrgID(orgId ?? '');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (branchController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return AlertDialog(
        title: Text(widget.isEdit ? AppString.editDepartment : AppString.addDepartment),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(() => CustomTextField(
                  controller: nameCtrl,
                  label: AppString.nameDepartment,
                  errorText: nameError.value.isEmpty ? null : nameError.value,
                  validator: (val) => Validators.validateInput(val, AppString.nameDepartment, 3),
                  onChanged: (val) {
                    nameError.value =
                        Validators.validateInput(val, AppString.nameDepartment, 3) ?? '';
                  },
                )),
                SizedBox(height: Dimensions.px12.h),

                if (!widget.isEdit)
                  DropdownButtonFormField<String>(
                    value: selectedBranch.value,
                    isExpanded: true,
                    decoration: InputDecoration(
                      //labelText: AppString.selectBranch,
                      filled: true,
                      fillColor: Colors.blue.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.blue, width: 2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      hintText: "Select Branch"

                    ),

                    items: branchController.branchListByOrgId.map((branch) {
                      return DropdownMenuItem<String>(
                        value: branch.id.toString(),
                        child: Text(branch.branchName ?? ''),
                      );
                    }).toList(),
                    onChanged: (val) => selectedBranch.value = val,
                    validator: (val) => val == null ? AppString.pleaseSelectBranch : null,
                  ),
              ],
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlue,
            ),
            onPressed: () => Get.back(),
            child: const Text(
              AppString.cancel,
              style: TextStyle(color: Colors.white),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlue,
            ),
            onPressed: _submit,
            child: Text(widget.isEdit ? AppString.update : AppString.save, style: const TextStyle(color: Colors.white),),
          ),
        ],
      );
    });
  }

  // @override
  // Widget build(BuildContext context) {
  //   return AlertDialog(
  //     title: Text(widget.isEdit ? AppString.editDepartment : AppString.addDepartment),
  //     content: Form(
  //       key: _formKey,
  //       child: SingleChildScrollView(
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Obx(() => CustomTextField(
  //               controller: nameCtrl,
  //               label: AppString.nameDepartment,
  //               errorText: nameError.value.isEmpty ? null : nameError.value,
  //               validator: (val) => Validators.validateInput(val, AppString.nameDepartment, 3),
  //               onChanged: (val) {
  //                 nameError.value =
  //                     Validators.validateInput(val, AppString.nameDepartment, 3) ?? '';
  //               },
  //             )),
  //             // CustomTextField(
  //             //   controller: nameCtrl,
  //             //   label: AppString.nameDepartment,
  //             // ),
  //             SizedBox(height: Dimensions.px12.h),
  //             if (!widget.isEdit) ...[
  //               Obx(() {
  //                 if (branchController.isLoading.value) {
  //                   return Center(child: Helper.platformProgressWidget());
  //                 }
  //
  //                 if (branchController.branchListByOrgId.isEmpty) {
  //                   return const Text(
  //                     AppString.noBranches,
  //                     style: TextStyle(color: Colors.red),
  //                   );
  //                 }
  //
  //                 return DropdownButtonFormField<String>(
  //                   value: selectedBranch.value,
  //                   isExpanded: true,
  //                   decoration: InputDecoration(
  //                     labelText: AppString.selectBranch,
  //                     filled: true,
  //                     fillColor: Colors.blue.shade50,
  //                     border: OutlineInputBorder(
  //                       borderRadius: BorderRadius.circular(8),
  //                       borderSide: BorderSide(color: Colors.grey.shade300),
  //                     ),
  //                     contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
  //                   ),
  //                   items: branchController.branchListByOrgId.map((branch) {
  //                     return DropdownMenuItem<String>(
  //                       value: branch.id.toString(),
  //                       child: Text(branch.branchName ?? ''),
  //                     );
  //                   }).toList(),
  //                   onChanged: (val) => selectedBranch.value = val,
  //                   validator: (val) => val == null ? AppString.pleaseSelectBranch : null,
  //                 );
  //               }),
  //             ],
  //           ],
  //         ),
  //       ),
  //     ),
  //     actions: [
  //       ElevatedButton(
  //         onPressed: () => Get.back(),
  //         child: Text(
  //           AppString.cancel,
  //           style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.grey),
  //         ),
  //       ),
  //       ElevatedButton(
  //         onPressed: _submit,
  //         child: Text(widget.isEdit ? AppString.update : AppString.save),
  //       ),
  //     ],
  //   );
  // }

  Future<void> _submit() async {


    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = nameCtrl.text.trim();
    //
    // if (name.isEmpty) {
    //   Get.snackbar(AppString.error, AppString.requiredNameDepartment);
    //   return;
    // }

    if (!widget.isEdit && (selectedOrg.value == null || selectedBranch.value == null)) {
      Get.snackbar(AppString.error, AppString.requiredOrganizationBranch);
      return;
    }

    final request = UpdateDepartmentRequest(departmentName: name);



    if (widget.isEdit) {
      await deptController.updateDepartment(widget.department!.id ?? '', request);
      // Get.back();
    } else {
      await deptController.addDepartment(
        nameCtrl.text.trim(),
        (selectedBranch.value ?? '0'),
      );
    }
    // Get.back();
    nameCtrl.clear();
  }
}

// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
// import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
// import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
//
// class DepartmentFilterSheet extends StatelessWidget {
//   const DepartmentFilterSheet({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final orgController = Get.put(OrganizationController());
//     final branchController = Get.put(BranchController());
//     final deptController = Get.put(DepartmentController());
//
//     final selectedOrg = RxnInt();
//     final selectedBranch = RxnInt();
//     final startDate = Rxn<DateTime>();
//     final endDate = Rxn<DateTime>();
//
//     if (orgController.organizationList.isEmpty) {
//       orgController.getAllOrganizations();
//     }
//
//     return Container(
//       padding: EdgeInsets.all(Dimensions.px16.r),
//       decoration: BoxDecoration(
//         color: Theme.of(context).scaffoldBackgroundColor,
//         borderRadius:  BorderRadius.vertical(top: Radius.circular(Dimensions.px16.r)),
//       ),
//       child: SingleChildScrollView(
//         child: Obx(() => Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Text(
//                 AppString.filterDepartment,
//                 style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
//               ),
//             ),
//             SizedBox(height: Dimensions.px20.h),
//
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Theme.of(context).colorScheme.primaryContainer,
//                     ),
//                     onPressed: () async {
//                       final picked = await showDatePicker(
//                         context: context,
//                         initialDate: startDate.value ?? DateTime.now(),
//                         firstDate: DateTime(2020),
//                         lastDate: DateTime.now(),
//                       );
//                       if (picked != null) startDate.value = picked;
//                     },
//                     child: Text(
//                       startDate.value == null
//                           ? AppString.startDate
//                           : '${AppString.start}: ${startDate.value!.toLocal().toString().split(' ')[0]}',
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: Dimensions.px10.w),
//                 Expanded(
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Theme.of(context).colorScheme.primaryContainer,
//                     ),
//                     onPressed: () async {
//                       final picked = await showDatePicker(
//                         context: context,
//                         initialDate: endDate.value ?? DateTime.now(),
//                         firstDate: DateTime(2020),
//                         lastDate: DateTime.now(),
//                       );
//                       if (picked != null) endDate.value = picked;
//                     },
//                     child: Text(
//                       endDate.value == null
//                           ? AppString.endDate
//                           : '${AppString.end}: ${endDate.value!.toLocal().toString().split(' ')[0]}',
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: Dimensions.px20.h),
//
//             // DropdownButtonFormField<String>(
//             //   value: selectedOrg.value,
//             //   decoration: const InputDecoration(
//             //     labelText: AppString.selectOrganization,
//             //     border: OutlineInputBorder(),
//             //   ),
//             //   items: orgController.organizationList.map((org) {
//             //     return DropdownMenuItem(
//             //       value: org.id,
//             //       child: Text(org.name),
//             //     );
//             //   }).toList(),
//             //   onChanged: (val) async {
//             //     selectedOrg.value = val;
//             //     selectedBranch.value = null;
//             //     branchController.selectedOrgId.value = val as String?;
//             //     await branchController.getBranchListByOrgID(branchController.selectedOrgId.value ?? '');
//             //   },
//             // ),
//
//             SizedBox(height: Dimensions.px16.h),
//
//             if (branchController.isLoading.value)
//               Center(child: Helper.platformProgressWidget())
//             else if (branchController.selectedOrgId.value == null)
//               const Text(AppString.pleaseSelectOrganization, style: TextStyle(color: Colors.red))
//             else if (branchController.branchNameFilter.isEmpty)
//                 const Text(AppString.noBranches, style: TextStyle(color: Colors.red)),
//               // else
//               //   DropdownButtonFormField<int>(
//               //     value: selectedBranch.value,
//               //     decoration: const InputDecoration(
//               //       labelText: AppString.selectBranch,
//               //       border: OutlineInputBorder(),
//               //     ),
//               //     items: branchController.filteredBranches.map((branch) {
//               //       return DropdownMenuItem(
//               //         value: branch.,
//               //         child: Text(branch.name),
//               //       );
//               //     }).toList(),
//               //     onChanged: (val) => selectedBranch.value = val,
//               //   ),
//             SizedBox(height: Dimensions.px30.h),
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.filter_alt),
//                     label: const Text(AppString.applyFilter),
//                     onPressed: () {
//                       if (selectedOrg.value == null && selectedBranch.value == null && startDate.value == null && endDate.value == null) {
//                         Get.snackbar(AppString.error, AppString.pleaseSelectFilter);
//                         return;
//                       }
//
//                       deptController.startDate.value = startDate.value;
//                       deptController.endDate.value = endDate.value;
//                       deptController.selectedOrgId.value = selectedOrg.value;
//                       deptController.selectedBranchId.value = selectedBranch.value;
//                       deptController.applyFilters();
//                       Get.back();
//                     },
//                   ),
//                 ),
//                 SizedBox(width: Dimensions.px10.w),
//                 Expanded(
//                   child: OutlinedButton.icon(
//                     icon: const Icon(Icons.clear),
//                     label: const Text(AppString.clearFilter,),
//                     onPressed: () {
//                       deptController.clearFilters();
//                       Get.back();
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         )),
//       ),
//     );
//   }
// }

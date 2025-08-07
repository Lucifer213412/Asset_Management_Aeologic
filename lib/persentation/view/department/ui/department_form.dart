// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/constants/validators.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
// import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
// import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
// import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
// import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:searchable_paginated_dropdown/searchable_paginated_dropdown.dart';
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
//   final branchController = Get.put(BranchController());
//   final deptController = Get.put(DepartmentController());
//
//   final nameCtrl = TextEditingController();
//   final selectedOrg = RxnString();
//   final selectedBranch = RxnString();
//
//   final _formKey = GlobalKey<FormState>();
//
//   final RxString nameError = ''.obs;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeData();
//   }
//   Future<void> _initializeData() async {
//     final orgId = await SharedPreference.getOrganizationId();
//     selectedOrg.value = orgId;
//     branchController.selectedOrgId.value = orgId;
//
//     await branchController.getBranchListByOrgID(orgId ?? '');
//
//     if (widget.isEdit) {
//       nameCtrl.text = widget.department?.departmentName ?? '';
//       selectedBranch.value = widget.department?.branch?.id;
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       if (branchController.isLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       return AlertDialog(
//         title: Text(
//             widget.isEdit ? AppString.editDepartment : AppString.addDepartment),
//         content: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             physics: const ClampingScrollPhysics(),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildSectionTitle(AppString.department),
//                 Obx(() => CustomTextField(
//                       controller: nameCtrl,
//                       label: AppString.nameDepartment,
//                       errorText:
//                           nameError.value.isEmpty ? null : nameError.value,
//                       validator: (val) => Validators.validateInput(
//                           val, AppString.nameDepartment, 3),
//                       onChanged: (val) {
//                         nameError.value = Validators.validateInput(
//                                 val, AppString.nameDepartment, 3) ??
//                             '';
//                       },
//                     )),
//                 SizedBox(height: Dimensions.px12.h),
//
//
//                 _buildSectionTitle(AppString.branch),
//                 DropdownButtonFormField<String>(
//                   value: selectedBranch.value,
//                   isExpanded: true,
//                   decoration: InputDecoration(
//                     hintText: "Select Branch",
//                     filled: true,
//                     fillColor: Colors.blue.shade50,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: const BorderSide(color: Colors.blue, width: 2),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   items: branchController.branchListByOrgId.map((branch) {
//                     return DropdownMenuItem<String>(
//                       value: branch.id.toString(),
//                       child: Text(branch.branchName ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) => selectedBranch.value = val,
//                   validator: (val) => val == null ? AppString.pleaseSelectBranch : null,
//                 ),
//               ],
//             ),
//           ),
//         ),
//         actions: [
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.lightBlue,
//             ),
//             onPressed: () => Get.back(),
//             child: const Text(
//               AppString.cancel,
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.lightBlue,
//             ),
//             onPressed: _submit,
//             child: Text(
//               widget.isEdit ? AppString.update : AppString.save,
//               style: const TextStyle(color: Colors.white),
//             ),
//           ),
//         ],
//       );
//     });
//   }
//
//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(
//           fontSize: Dimensions.px16.sp,
//           fontWeight: FontWeight.bold,
//           color: Colors.blueAccent),
//     );
//   }
//
//   Future<void> _submit() async {
//     if (!(_formKey.currentState?.validate() ?? false)) return;
//
//     final name = nameCtrl.text.trim();
//
//     if (!widget.isEdit &&
//         (selectedOrg.value == null || selectedBranch.value == null)) {
//       Get.snackbar(AppString.error, AppString.requiredOrganizationBranch);
//       return;
//     }
//
//     final request = UpdateDepartmentRequest(departmentName: name);
//
//     if (widget.isEdit) {
//       await deptController.updateDepartment(
//           widget.department!.id ?? '', request);
//       // Get.back();
//     } else {
//       await deptController.addDepartment(
//         nameCtrl.text.trim(),
//         (selectedBranch.value ?? '0'),
//       );
//     }
//     // Get.back();
//     nameCtrl.clear();
//   }
//
//   List<SearchableDropdownMenuItem<String>> getPaginatedItems() {
//     final items = branchController.branchListByOrgId.map((branch) {
//       return SearchableDropdownMenuItem<String>(
//         value: branch.id ?? '',
//         label: branch.branchName ?? '',
//         child: Text(branch.branchName ?? ''),
//       );
//     }).toList();
//
//     if (branchController.hasMoreBranches.value) {
//       items.add(SearchableDropdownMenuItem<String>(
//         value: '__loading__',
//         label: '',
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Obx(() => branchController.isPaginating.value
//                 ? const CircularProgressIndicator()
//                 : const SizedBox()),
//           ),
//         ),
//       ));
//     }
//
//     return items;
//   }
//
// }

// Add Pagination in Dropdown below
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
import 'package:high_q_paginated_drop_down/high_q_paginated_drop_down.dart';
import 'package:searchable_paginated_dropdown/searchable_paginated_dropdown.dart';

class DepartmentFormDialog extends StatefulWidget {
  final bool isEdit;
  final DepartmentData? department;

  const DepartmentFormDialog({super.key, this.isEdit = false, this.department});

  @override
  State<DepartmentFormDialog> createState() => _DepartmentFormDialogState();
}

class _DepartmentFormDialogState extends State<DepartmentFormDialog> {
  final branchController = Get.put(BranchController());
  final deptController = Get.put(DepartmentController());

  final nameCtrl = TextEditingController();
  final selectedOrg = RxnString();
  final selectedBranch = RxnString();
  final searchController = TextEditingController(); // Add search controller

  final _formKey = GlobalKey<FormState>();
  final scrollController = ScrollController(); // Add scroll controller

  final RxString nameError = ''.obs;
  final RxInt currentPage = 1.obs; // Track current page
  final RxString currentSearch = ''.obs; // Track current search term

  final dropdownController = SearchableDropdownController<String>();

  @override
  void initState() {
    super.initState();
    _initializeData();
    scrollController.addListener(_scrollListener);


  }

  @override
  void dispose() {
    scrollController.dispose();
    searchController.dispose();
    branchController.branchListByOrgId.clear();
    super.dispose();
  }

  Future<void> _initializeData() async {
    if (widget.isEdit) {
      nameCtrl.text = widget.department?.departmentName ?? '';
      selectedBranch.value = widget.department?.branch?.id;
    } else {
      final orgId = await SharedPreference.getOrganizationId();
      selectedOrg.value = orgId;
      branchController.selectedOrgId.value = orgId;
      await branchController.getBranchListByOrgID(orgId ?? '');
    }
  }

  void _scrollListener() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      if (branchController.hasMoreBranches.value) {
        currentPage.value++;
        _loadMoreBranches();
      }
    }
  }

  Future<void> _loadMoreBranches() async {
    await branchController.getBranchListByOrgID(
      selectedOrg.value ?? '',
      page: currentPage.value,
      limit: 10,
      search: currentSearch.value,
      isPagination: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (branchController.isLoading.value &&
          !branchController.isPaginating.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return AlertDialog(
        title: Text(
            widget.isEdit ? AppString.editDepartment : AppString.addDepartment),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle(AppString.department),
                Obx(() => CustomTextField(
                      controller: nameCtrl,
                      label: AppString.nameDepartment,
                      errorText:
                          nameError.value.isEmpty ? null : nameError.value,
                      validator: (val) => Validators.validateInput(
                          val, AppString.nameDepartment, 3),
                      onChanged: (val) {
                        nameError.value = Validators.validateInput(
                                val, AppString.nameDepartment, 3) ??
                            '';
                      },
                    )),
                SizedBox(height: Dimensions.px12.h),
                if (!widget.isEdit) _buildSectionTitle(AppString.branch),
                // ConstrainedBox(
                //   constraints: BoxConstraints(
                //     maxWidth: MediaQuery.of(context).size.width * 0.8,
                //   ),
                //   child: FormField<String>(
                //     validator: (val) =>
                //     val == null || val.isEmpty ? AppString.pleaseSelectBranch : null,
                //     builder: (state) {
                //       return
                //         HighQPaginatedDropdown<String>.paginated(
                //         controller: PaginatedSearchDropdownController<String>(),
                //         requestItemCount: 10,
                //         showTextField: true,
                //         searchDelayDuration: const Duration(milliseconds: 500),
                //         searchHintText: 'Search Branches...',
                //         textFieldDecoration: InputDecoration(
                //           hintText: 'Search Branch...',
                //           prefixIcon: const Icon(Icons.search),
                //           border: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(8),
                //             borderSide: BorderSide(color: Colors.grey.shade300),
                //           ),
                //         ),
                //         width: double.infinity,
                //         dropDownMaxHeight: MediaQuery.of(context).size.height * 0.4,
                //         isDialogExpanded: false,
                //         trailingIcon: const Icon(Icons.arrow_drop_down),
                //         trailingClearIcon: const Icon(Icons.clear),
                //         hasTrailingClearIcon: true,
                //         backgroundDecoration: (child) => InputDecorator(
                //           decoration: InputDecoration(
                //             filled: true,
                //             fillColor: Colors.blue.shade50,
                //             border: OutlineInputBorder(
                //               borderRadius: BorderRadius.circular(8),
                //               borderSide: BorderSide(color: Colors.grey.shade300),
                //             ),
                //             errorText: state.errorText,
                //           ),
                //           child: child,
                //         ),
                //         paginatedRequest: (int page, String? searchKey) async {
                //           final orgId = selectedOrg.value;
                //           if (orgId == null || orgId.isEmpty) return [];
                //
                //           if (page == 1) {
                //             branchController.branchListByOrgId.clear();
                //             branchController.currentPage = 1;
                //             branchController.hasMoreBranches.value = true;
                //           }
                //
                //           currentSearch.value = searchKey ?? '';
                //
                //           final fetchedBranches = await branchController.getBranchListByOrgID(
                //             orgId,
                //             page: page,
                //             limit: 10,
                //             search: searchKey ?? '',
                //             isPagination: true,
                //           );
                //
                //           return fetchedBranches
                //               .map((branch) => MenuItemModel<String>(
                //             value: branch.id ?? '',
                //             label: branch.branchName ?? '',
                //             child: Text(branch.branchName ?? ''),
                //           ))
                //               .toList();
                //         },
                //         initialValue: selectedBranch.value == null
                //             ? null
                //             : MenuItemModel<String>(
                //           value: selectedBranch.value!,
                //           label: branchController.branchListByOrgId
                //               .firstWhereOrNull(
                //                   (b) => b.id == selectedBranch.value)
                //               ?.branchName ??
                //               '',
                //           child: Text(
                //             branchController.branchListByOrgId
                //                 .firstWhereOrNull(
                //                     (b) => b.id == selectedBranch.value)
                //                 ?.branchName ??
                //                 '',
                //           ),
                //         ),
                //         onChanged: (String? val) {
                //           if (val != null && val != '__loading__') {
                //             selectedBranch.value = val;
                //             state.didChange(val);
                //           }
                //         },
                //         isEnabled: true,
                //       );
                //     },
                //   ),
                // ),
                ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.8,
                    ),
                    child:
                    SearchableDropdownFormField<String>.paginated(
                      key: const Key('branchDropdown'),
                      hintText: const Text('Select Branch'),
                      initialValue: selectedBranch.value == null
                          ? null
                          : SearchableDropdownMenuItem<String>(
                        value: selectedBranch.value!,
                        label: branchController.branchListByOrgId
                            .firstWhereOrNull((b) => b.id == selectedBranch.value)
                            ?.branchName ??
                            '',
                        child: Text(branchController.branchListByOrgId
                            .firstWhereOrNull((b) => b.id == selectedBranch.value)
                            ?.branchName ??
                            ''),
                      ),

                      requestItemCount: 10,
                      searchHintText: 'Search Branches...',
                      changeCompletionDelay: const Duration(milliseconds: 500),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      isDialogExpanded: false,
                      dropDownMaxHeight: MediaQuery.of(context).size.height * 0.4,
                      trailingIcon: const Icon(Icons.arrow_drop_down),
                      //leadingIcon: const Icon(Icons.search),
                      hasTrailingClearIcon: true,
                      trailingClearIcon: const Icon(Icons.clear),
                      backgroundDecoration: (child) => InputDecorator(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.blue.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                        child: child,
                      ),
                      paginatedRequest: (int page, String? searchKey) async {
                        final orgId = selectedOrg.value;
                        if (orgId == null || orgId.isEmpty) return [];

                        if (page == 1) {
                          branchController.branchListByOrgId.clear();
                          branchController.currentPage = 1;
                          branchController.hasMoreBranches.value = true;
                        }

                        currentSearch.value = searchKey ?? '';

                        final fetchedBranches = await branchController.getBranchListByOrgID(
                          orgId,
                          page: page,
                          limit: 10,
                          search: searchKey ?? '',
                          isPagination: true,
                        );

                        return fetchedBranches
                            .map((branch) => SearchableDropdownMenuItem<String>(
                          value: branch.id ?? '',
                          label: branch.branchName ?? '',
                          child: Text(branch.branchName ?? ''),
                        ))
                            .toList();
                      },
                      onChanged: (String? val) {
                        if (val != '__loading__') selectedBranch.value = val;
                      },
                      validator: (val) =>
                      val == null || val.isEmpty ? AppString.pleaseSelectBranch : null,
                    )


                  // SearchableDropdownFormField<String>.paginated(
                    //   hintText: const Text('Select Branch'),
                    //   initialValue: selectedBranch.value == null
                    //       ? null
                    //       : SearchableDropdownMenuItem<String>(
                    //           value: selectedBranch.value!,
                    //           label: branchController.branchListByOrgId
                    //                   .firstWhereOrNull(
                    //                       (b) => b.id == selectedBranch.value)
                    //                   ?.branchName ??
                    //               '',
                    //           child: Text(branchController.branchListByOrgId
                    //                   .firstWhereOrNull(
                    //                       (b) => b.id == selectedBranch.value)
                    //                   ?.branchName ??
                    //               ''),
                    //         ),
                    //   requestItemCount: 10,
                    //   margin: const EdgeInsets.symmetric(vertical: 8),
                    //   paginatedRequest: (int page, String? searchKey) async {
                    //     final orgId = selectedOrg.value;
                    //     if (orgId == null || orgId.isEmpty) return [];
                    //
                    //     // If it's a new search or search cleared, reset branch list
                    //     if (page == 1) {
                    //       branchController.branchListByOrgId.clear();
                    //       branchController.currentPage = 1; // reset page counter in controller
                    //       branchController.hasMoreBranches.value = true;
                    //     }
                    //
                    //     final fetchedBranches = await branchController.getBranchListByOrgID(
                    //       orgId,
                    //       page: page,
                    //       limit: 10,
                    //       search: searchKey ?? '',
                    //       isPagination: true,
                    //     );
                    //
                    //     return fetchedBranches
                    //         .map((branch) => SearchableDropdownMenuItem<String>(
                    //       value: branch.id ?? '',
                    //       label: branch.branchName ?? '',
                    //       child: Text(branch.branchName ?? ''),
                    //     ))
                    //         .toList();
                    //   },
                    //   // paginatedRequest: (int page, String? searchKey) async {
                    //   //   final orgId = selectedOrg.value;
                    //   //   if (orgId == null || orgId.isEmpty) return [];
                    //   //
                    //   //   // Reset list if it's a new search
                    //   //   if (page == 1) {
                    //   //     branchController.branchListByOrgId.clear();
                    //   //   }
                    //   //
                    //   //   await branchController.getBranchListByOrgID(
                    //   //     orgId,
                    //   //     page: page,
                    //   //     limit: 10,
                    //   //     search: searchKey ?? '',
                    //   //     isPagination: true,
                    //   //   );
                    //   //
                    //   //   return branchController.branchListByOrgId
                    //   //       .map((branch) => SearchableDropdownMenuItem<String>(
                    //   //             value: branch.id ?? '',
                    //   //             label: branch.branchName ?? '',
                    //   //             child: Text(branch.branchName ?? ''),
                    //   //           ))
                    //   //       .toList();
                    //   // },
                    //   onChanged: (String? val) {
                    //     if (val != '__loading__') selectedBranch.value = val;
                    //   },
                    //   validator: (val) => val == null || val.isEmpty
                    //       ? AppString.pleaseSelectBranch
                    //       : null,
                    //   backgroundDecoration: (child) => InputDecorator(
                    //     decoration: InputDecoration(
                    //       filled: true,
                    //       fillColor: Colors.blue.shade50,
                    //       border: OutlineInputBorder(
                    //         borderRadius: BorderRadius.circular(8),
                    //         borderSide: BorderSide(color: Colors.grey.shade300),
                    //       ),
                    //     ),
                    //     child: child,
                    //   ),
                    //   // Add these parameters to fix positioning issues
                    //   dropDownMaxHeight:
                    //       MediaQuery.of(context).size.height * 0.4,
                    //   isDialogExpanded: false,
                    //   dialogOffset: 0,
                    //   //noRecordText: const Text('No branches found'),
                    //   searchHintText: 'Search Branches...',
                    //   trailingIcon: const Icon(Icons.arrow_drop_down),
                    //   //leadingIcon: const Icon(Icons.search),
                    //   changeCompletionDelay: const Duration(milliseconds: 500),
                    // )
                )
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
            child: Text(
              widget.isEdit ? AppString.update : AppString.save,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
          fontSize: Dimensions.px16.sp,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent),
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = nameCtrl.text.trim();

    if (!widget.isEdit &&
        (selectedOrg.value == null || selectedBranch.value == null)) {
      Get.snackbar(AppString.error, AppString.requiredOrganizationBranch);
      return;
    }

    final request = UpdateDepartmentRequest(departmentName: name);

    if (widget.isEdit) {
      await deptController.updateDepartment(
          widget.department!.id ?? '', request);
    } else {
      await deptController.addDepartment(
        nameCtrl.text.trim(),
        (selectedBranch.value ?? '0'),
      );
    }
  }
}

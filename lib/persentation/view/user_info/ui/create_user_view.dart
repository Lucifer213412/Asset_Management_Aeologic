import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/font_weight_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
import 'package:assest_managment/persentation/view/user_info/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:searchable_paginated_dropdown/searchable_paginated_dropdown.dart';

class CreateUserPage extends StatefulWidget {
  final UserListModel? user;
  final bool? isEdit;

  const CreateUserPage({super.key, this.user, this.isEdit});

  @override
  State<CreateUserPage> createState() => _CreateUserPageState();
}

class _CreateUserPageState extends State<CreateUserPage> {
  late UserController controller;
  final _formKey = GlobalKey<FormState>();

  BranchController branchController = Get.put(BranchController());
  DepartmentController departmentController = Get.put(DepartmentController());

  final selectedOrg = RxnString();
  final RxString currentSearch = ''.obs;

  get isSuperAdmin => SharedPreference.getUserRole();

  @override
  void initState() {
    super.initState();
    controller = Get.find<UserController>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.user != null && widget.isEdit == true) {
        await controller.populateFieldsForEdit(widget.user!);
      } else {
        controller.clearFields();

        final orgId = await SharedPreference.getUserOrganizationId();
        if (orgId != null && orgId.isNotEmpty) {
          final orgResponse = await controller.fetchOrganizationById(orgId);
          if (orgResponse != null) {
            final org = orgResponse.data.result;
            controller.selectedOrganization.value = org;
            await controller.fetchBranchByOrgId(org.id.toString());
          }
        }
      }
    });
  }

  @override
  void dispose() {
    controller.clearFields();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.isEdit == true ? AppString.editUser : AppString.addUser),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Obx(() => controller.isLoading.value
            ? Center(child: Helper.platformProgressWidget())
            : Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Dimensions.px20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle(AppString.userName),
                Obx(() => CustomInputField(
                  controller: controller.nameController,
                  inputType: TextInputType.name,
                  maxLength: 25,
                  errorText: controller.userNameError.value.isEmpty ? null : controller.userNameError.value,
                  onChanged: (val) {
                    controller.isNameDirty.value = true;
                    controller.userNameError.value = Validators.validateName(val, AppString.userName, 3) ?? '';
                  },
                  hintText: " Enter User Name",
                )),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.phone),
                Obx(() => CustomInputField(
                  controller: controller.phoneController,
                  inputType: TextInputType.phone,
                  maxLength: 10,
                  errorText: controller.phoneError.value.isEmpty ? null : controller.phoneError.value,
                  onChanged: (val) {
                    controller.isPhoneDirty.value = true;
                    controller.phoneError.value = Validators.validatePhone(val) ?? '';
                  },
                  hintText: "Enter Phone Number",
                )),
                SizedBox(height: Dimensions.px10.h),
                _buildSectionTitle(AppString.email),
                Obx(() => CustomInputField(
                  controller: controller.emailController,
                  inputType: TextInputType.emailAddress,
                  enabled: !(widget.isEdit == true),
                  maxLength: 25,
                  errorText: controller.emailError.value.isEmpty ? null : controller.emailError.value,
                  onChanged: (val) {
                    controller.isEmailDirty.value = true;
                    controller.emailError.value = Validators.validateEmail(val) ?? '';
                  },
                  hintText: "Enter Email ID",
                )),
                SizedBox(height: Dimensions.px12.h),
                _buildSectionTitle(AppString.userRole),
                Obx(() => _buildDropdown<String>(
                    value: controller.selectedUserType.value,
                    items: SharedPreference.getUserRole() == "SUPERADMIN"
                        ? controller.superAdminAssignedRole
                        : controller.userAdminAssignedRole,
                    onChanged: (val) {
                      controller.selectedUserType.value = val;
                      controller.userTypeError.value = '';
                    },
                    errorText: controller.userTypeError.value,
                    validatorMessage: AppString.pleaseSelectUserType,
                    hintText: 'Select Role')),
                SizedBox(height: Dimensions.px16.h),
                _buildSectionTitle(AppString.selectStatus),
                Obx(() => _buildDropdown<String>(
                    value: controller.selectedStatus.value,
                    items: controller.statusList,
                    onChanged: (val) {
                      controller.selectedStatus.value = val;
                      controller.statusError.value = '';
                    },
                    errorText: controller.statusError.value,
                    validatorMessage: AppString.pleaseSelectStatus,
                    hintText: 'Select Status')),
                if (SharedPreference.getUserRole() == "SUPER ADMIN") ...[
                  SizedBox(height: Dimensions.px12.h),
                  _buildSectionTitle(AppString.branch),
                  TextFormField(
                    enabled: false,
                    initialValue: "N/A",
                    decoration: const InputDecoration(
                      labelText: AppString.selectBranch,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: Dimensions.px12.h),
                  _buildSectionTitle(AppString.department),
                  TextFormField(
                    enabled: false,
                    initialValue: "N/A",
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ] else ...[
                  SizedBox(height: Dimensions.px12.h),
                  _buildSectionTitle(AppString.branch),
                  Obx(() => SearchableDropdownFormField<BranchByOrg>.paginated(
                    margin: EdgeInsets.zero,
                    hintText: const Text('Select Branch', style: TextStyle(fontWeight: FontWeight.bold)),
                    initialValue: controller.selectedBranch.value == null
                        ? null
                        : SearchableDropdownMenuItem<BranchByOrg>(
                      value: controller.selectedBranch.value!,
                      label: controller.selectedBranch.value?.branchName ?? '',
                      child: Text(controller.selectedBranch.value?.branchName ?? '', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    requestItemCount: 10,
                    paginatedRequest: (int page, String? searchKey) async {
                      final branches = await branchController.getBranchListByOrgID(
                        controller.selectedOrganization.value?.id ?? '',
                        page: page,
                        limit: 10,
                        search: searchKey ?? '',
                        isPagination: true
                      );
                      return branches.map((branch) => SearchableDropdownMenuItem<BranchByOrg>(
                        value: branch,
                        label: branch.branchName ?? '',
                        child: Text(branch.branchName ?? ''),
                      )).toList();
                      // final branches = await controller.fetchBranchListPaginated(
                      //   page: page,
                      //   limit: 10,
                      //   searchKey: searchKey ?? '',
                      // );

                      // return branches.map((branch) => SearchableDropdownMenuItem<BranchByOrg>(
                      //   value: branch,
                      //   label: branch.branchName ?? '',
                      //   child: Text(branch.branchName ?? ''),
                      // )).toList();
                    },
                    onChanged: (BranchByOrg? val) {
                      controller.selectedBranch.value = val;
                      controller.branchError.value = '';
                      controller.onBranchSelected(val);
                    },
                    validator: (val) => val == null ? AppString.pleaseSelectBranch : null,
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
                  )),
                  SizedBox(height: Dimensions.px12.h),
                  _buildSectionTitle(AppString.department),
                  Obx(() => SearchableDropdownFormField<DepartmentsByBranch>.paginated(
                      margin: EdgeInsets.zero,
                    hintText: const Text('Select Department' , style: TextStyle(fontWeight: FontWeight.bold)),
                    initialValue: controller.selectedDepartment.value == null
                        ? null
                        : SearchableDropdownMenuItem<DepartmentsByBranch>(
                      value: controller.selectedDepartment.value!,
                      label: controller.selectedDepartment.value?.departmentName ?? '',
                      child: Text(controller.selectedDepartment.value?.departmentName ?? '', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    requestItemCount: 10,
                    paginatedRequest: (int page, String? searchKey) async {
                      await controller.fetchDepartmentByBranchId(
                        controller.selectedBranch.value?.id ?? '',
                        page: page,
                        limit: 10,
                        search: searchKey ?? '',
                        isPagination: true,
                      );

                      return controller.departmentList.map((dept) => SearchableDropdownMenuItem<DepartmentsByBranch>(
                        value: dept,
                        label: dept.departmentName ?? '',
                        child: Text(dept.departmentName ?? '', style: TextStyle(fontWeight: FontWeight.bold)),
                      )).toList();
                    },

                    onChanged: (DepartmentsByBranch? val) {
                      controller.selectedDepartment.value = val;
                      controller.departmentError.value = '';
                    },
                    validator: (val) => val == null ? AppString.pleaseSelectDepartment : null,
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
                  )),
                ],

                SizedBox(height: Dimensions.px40.h),
                SizedBox(
                  width: double.infinity,
                  height: Dimensions.px50.h,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                    ),
                    onPressed: () {
                      controller.userNameError.value = Validators.validateName(controller.nameController.text.trim(), AppString.userName, 3) ?? '';
                      controller.phoneError.value = Validators.validatePhone(controller.phoneController.text.trim()) ?? '';
                      controller.emailError.value = Validators.validateEmail(controller.emailController.text.trim()) ?? '';
                      controller.userTypeError.value = controller.selectedUserType.value == null ? AppString.pleaseSelectUserType : '';
                      controller.statusError.value = controller.selectedStatus.value == null ? AppString.pleaseSelectStatus : '';
                      controller.branchError.value = controller.selectedBranch.value == null ? AppString.pleaseSelectBranch : '';
                      controller.departmentError.value = controller.selectedDepartment.value == null ? AppString.pleaseSelectDepartment : '';
                      if (controller.userNameError.value.isNotEmpty ||
                          controller.phoneError.value.isNotEmpty ||
                          controller.emailError.value.isNotEmpty ||
                          controller.userTypeError.value.isNotEmpty ||
                          controller.statusError.value.isNotEmpty ||
                          controller.branchError.value.isNotEmpty ||
                          controller.departmentError.value.isNotEmpty) {
                        return;
                      }
                      final userRequest = StandardUserRequest(
                        userName: controller.nameController.text.trim(),
                        email: controller.emailController.text.trim(),
                        phone: controller.phoneController.text.trim(),
                        userRole: controller.selectedUserType.value ?? "",
                        status: controller.selectedStatus.value ?? "",
                        companyId: controller.selectedOrganization.value?.id ?? "",
                        branchId: controller.selectedBranch.value?.id ?? "",
                        departmentId: controller.selectedDepartment.value?.id ?? "",
                      );

                      if (widget.isEdit == true && widget.user?.id != null) {
                        final original = widget.user!;
                        final bool isChanged = original.userName != userRequest.userName ||
                            original.email != userRequest.email ||
                            original.phone != userRequest.phone ||
                            original.userRole != userRequest.userRole ||
                            original.status != userRequest.status ||
                            (original.company?.id ?? '') != userRequest.companyId ||
                            (original.branch?.id ?? '') != userRequest.branchId ||
                            (original.department?.id ?? '') != userRequest.departmentId;

                        if (!isChanged) {
                          Get.back();
                          showNoteSnackBar(message: "No changes made to User");
                          return;
                        }

                        controller.updateUser(original.id, userRequest);
                      } else {
                        controller.createUser();
                      }
                    },
                    label: Text(
                      widget.isEdit == true ? AppString.update : AppString.save,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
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
      style: TextStyle(
          fontSize: Dimensions.px16.sp,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent),
    );
  }

  Widget _buildDropdown<T>({
    String? label,
    required T? value,
    required List<T> items,
    String Function(T)? display,
    required void Function(T?)? onChanged,
    required String validatorMessage,
    String? errorText,
    String hintText = 'Select',
  }) {
    return DropdownButtonFormField<T>(
      style: const TextStyle(
          fontWeight: FontWeight.bold, color: Colors.black),
      value: value,
      isExpanded: true,
      isDense: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.blue.shade50,
        labelText: label,
        border: const OutlineInputBorder(),
        errorText: errorText?.isEmpty ?? true ? null : errorText,
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(4),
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

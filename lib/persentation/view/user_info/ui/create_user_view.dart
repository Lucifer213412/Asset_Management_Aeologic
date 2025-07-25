import 'package:assest_managment/core/constants/dimensions_constant.dart';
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
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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
        title: Text(
            widget.isEdit == true ? AppString.editUser : AppString.addUser),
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
                            maxLength: 25, // ← Enforce max length here
                            errorText: controller.userNameError.value.isEmpty
                                ? null
                                : controller.userNameError.value,
                            onChanged: (val) {
                              controller.isNameDirty.value = true;
                              controller.userNameError.value =
                                  Validators.validateName(
                                          val, AppString.userName, 3) ??
                                      '';
                            },
                            // validator: (val) =>
                            //     Validators.validateName(val, AppString.userName, 3),
                            hintText: " Enter User Name",
                          )),
                      SizedBox(height: Dimensions.px12.h),
                      _buildSectionTitle(AppString.phone),
                      Obx(() => CustomInputField(
                            controller: controller.phoneController,
                            //label: AppString.phone,
                            inputType: TextInputType.phone,
                            maxLength: 10,
                            errorText: controller.phoneError.value.isEmpty
                                ? null
                                : controller.phoneError.value,
                            onChanged: (val) {
                              controller.isPhoneDirty.value = true;
                              controller.phoneError.value =
                                  Validators.validatePhone(val) ?? '';
                            },
                            // validator: Validators.validatePhone,
                            hintText: "Enter Phone Number",
                          )),
                      SizedBox(height: Dimensions.px10.h),
                      _buildSectionTitle(AppString.email),
                      Obx(() => CustomInputField(
                            controller: controller.emailController,
                            inputType: TextInputType.emailAddress,
                            enabled: !(widget.isEdit ==
                                true),
                            maxLength: 25,
                            errorText: controller.emailError.value.isEmpty
                                ? null
                                : controller.emailError.value,
                            onChanged: (val) {
                              controller.isEmailDirty.value = true;
                              controller.emailError.value =
                                  Validators.validateEmail(val) ?? '';
                            },
                            hintText: "Enter Email ID",
                          )),
                      SizedBox(height: Dimensions.px12.h),
                      _buildSectionTitle(AppString.userRole),
                      Obx(() => _buildDropdown<String>(
                          //label: AppString.userRole,
                          value: controller.selectedUserType.value,
                          items: controller.superAdminAssignedRole,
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
                          //label: AppString.selectStatus,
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
                            //labelText: AppString.selectDepartment,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ] else ...[
                        SizedBox(height: Dimensions.px12.h),
                        _buildSectionTitle(AppString.branch),
                        Obx(() => _buildDropdown<BranchByOrg>(
                            //label: AppString.selectBranch,
                            value: controller.selectedBranch.value,
                            items: controller.branchList,
                            display: (branch) => branch.branchName ?? 'No Data',
                            onChanged: (val) {
                              controller.onBranchSelected(val);
                              controller.branchError.value = '';
                            },
                            errorText: controller.branchError.value,
                            validatorMessage: AppString.pleaseSelectBranch,
                            hintText: 'Select Branch')),
                        SizedBox(height: Dimensions.px12.h),
                        _buildSectionTitle(AppString.department),
                        Obx(() {
                          final departments = controller.departmentList;
                          if (departments.length == 1 &&
                              controller.selectedDepartment.value == null) {
                            controller.selectedDepartment.value =
                                departments.first;
                          }
                          final selectedDept =
                              controller.selectedDepartment.value;

                          if (departments.length == 0) {
                            return DropdownButtonFormField<String>(
                              isExpanded: true,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.blue.shade50,
                                border: const OutlineInputBorder(),
                                //labelText: AppString.selectDepartment,
                                errorText: controller.departmentError.value.isEmpty
                                    ? null
                                    : controller.departmentError.value,
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              value: 'no_department',
                              items: const [
                                DropdownMenuItem(
                                  value: 'no_department',
                                  child: Text(
                                    'No Department Found',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                              onChanged: null, // prevent user selection (optional)
                              validator: (_) => null, // don't show validation error
                            );
                          }

                          if (departments.length == 1) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  style: const TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                  //enabled: false,
                                  initialValue:
                                      departments.first.departmentName ?? 'N/A',
                                  decoration: InputDecoration(
                                    focusColor: Colors.blue,
                                    filled: true,
                                    fillColor: Colors.blue.shade50,
                                    //labelText: AppString.selectDepartment,
                                    border: const OutlineInputBorder(),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: const BorderSide(
                                          color: Colors.blue, width: 2),
                                    ),
                                  ),
                                  enabled: false,
                                ),
                              ],
                            );
                          } else {
                            return _buildDropdown<DepartmentsByBranch>(
                              value: selectedDept,
                              items: departments,
                              display: (dept) =>
                                  dept.departmentName ?? "No Data",
                              onChanged: (val) {
                                controller.selectedDepartment.value = val;
                                controller.departmentError.value = '';
                              },
                              errorText: controller.departmentError.value,
                              validatorMessage:
                                  AppString.pleaseSelectDepartment,
                              hintText: 'Select Department',
                            );
                          }
                        }),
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
                            controller.userNameError.value =
                                Validators.validateName(
                                        controller.nameController.text.trim(),
                                        AppString.userName,
                                        3) ??
                                    '';
                            controller
                                .phoneError.value = Validators.validatePhone(
                                    controller.phoneController.text.trim()) ??
                                '';
                            controller
                                .emailError.value = Validators.validateEmail(
                                    controller.emailController.text.trim()) ??
                                '';
                            controller.userTypeError.value =
                                controller.selectedUserType.value == null
                                    ? AppString.pleaseSelectUserType
                                    : '';
                            controller.statusError.value =
                                controller.selectedStatus.value == null
                                    ? AppString.pleaseSelectStatus
                                    : '';
                            controller.branchError.value =
                                controller.selectedBranch.value == null
                                    ? AppString.pleaseSelectBranch
                                    : '';
                            controller.departmentError.value =
                                controller.selectedDepartment.value == null
                                    ? AppString.pleaseSelectDepartment
                                    : '';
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
                              companyId:
                                  controller.selectedOrganization.value?.id ??
                                      "",
                              branchId:
                                  controller.selectedBranch.value?.id ?? "",
                              departmentId:
                                  controller.selectedDepartment.value?.id ?? "",
                            );

                            if (widget.isEdit == true &&
                                widget.user?.id != null) {
                              final original = widget.user!;
                              final bool isChanged = original.userName !=
                                      userRequest.userName ||
                                  original.email != userRequest.email ||
                                  original.phone != userRequest.phone ||
                                  original.userRole != userRequest.userRole ||
                                  original.status != userRequest.status ||
                                  (original.company?.id ?? '') !=
                                      userRequest.companyId ||
                                  (original.branch?.id ?? '') !=
                                      userRequest.branchId ||
                                  (original.department?.id ?? '') !=
                                      userRequest.departmentId;

                              if (!isChanged) {
                                Get.back();
                                showNoteSnackBar(message: "No changes made to User");
                                // Helper.showSnackBar(
                                //     title: "No Changes",
                                //     message: "No changes made to User");
                                return;
                              }

                              controller.updateUser(original.id, userRequest);
                            } else {
                              controller.createUser();
                            }
                          },
                          label: Text(
                            widget.isEdit == true
                                ? AppString.update
                                : AppString.save,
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
    String hintText = 'Select', // Add this optional parameter
  }) {
    return DropdownButtonFormField<T>(
      style: const TextStyle(
          fontWeight: FontWeight.bold, color: Colors.black // 🔹 Make text bold
          ),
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
      hint: Text(hintText), // This is the hint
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

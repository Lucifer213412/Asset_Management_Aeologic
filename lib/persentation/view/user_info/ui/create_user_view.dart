// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/constants/validators.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
// import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
// import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
// import 'package:assest_managment/domain/model/organization/organization_model.dart';
// import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
// import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
// import 'package:assest_managment/persentation/view/user_info/widget/custom_text_field.dart';
// import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CreateUserPage extends StatefulWidget {
//   final UserListModel? user;
//   final bool? isEdit;
//
//   const CreateUserPage({super.key, this.user, this.isEdit});
//
//   @override
//   State<CreateUserPage> createState() => _CreateUserPageState();
// }
//
// class _CreateUserPageState extends State<CreateUserPage> {
//   late UserController controller;
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   void initState()  {
//     super.initState();
//     controller = Get.find<UserController>();
//
//     // Handle editing scenario
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//     if (widget.user != null && widget.isEdit == true) {
//      await controller.populateFieldsForEdit(widget.user!);
//     } else {
//       controller.clearFields();
//     }
//   });
//   }
//
//   @override
//   void dispose() {
//     controller.clearFields(); // So fields are reset when returning
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.isEdit == true ? AppString.editUser : AppString.createUser),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: Obx(() => controller.isLoading.value
//             ? Center(child: Helper.platformProgressWidget())
//             : Form(
//           key: _formKey,
//        //   autovalidateMode: AutovalidateMode.onUserInteraction,
//           child: SingleChildScrollView(
//             padding: EdgeInsets.all(Dimensions.px20.r),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header
//                 Text(
//                   widget.isEdit == true ? AppString.updateUserDetails : AppString.fillUserInformation,
//                   style: Theme.of(context).textTheme.bodyMedium,
//                 ),
//                 SizedBox(height: Dimensions.px24.h),
//
//                 // Section: Basic Info
//                 _buildSectionTitle(AppString.basicInformation),
//                 SizedBox(height: Dimensions.px12.h),
//                 CustomInputField(   controller: controller.nameController, label: AppString.userName, inputType:  TextInputType.name, validator: Validators.validateName,),
//                 SizedBox(height: Dimensions.px16.h),
//                 CustomInputField(   controller: controller.phoneController, label: AppString.phone, inputType:  TextInputType.phone, validator: Validators.validatePhone, maxLength: 10,),
//                 SizedBox(height: Dimensions.px16.h),
//                 CustomInputField(   controller: controller.emailController, label: AppString.email, inputType:  TextInputType.emailAddress, validator: Validators.validateEmail,),
//                 // SizedBox(height: Dimensions.px16.h),
//                 // Obx(() => CustomInputField( controller:
//                 //   controller.passwordController,label:
//                 //   AppString.password,
//                 //   validator:
//                 //   Validators.validatePassword,
//                 //   isObscure: controller.isPasswordHidden.value,
//                 //   inputType: TextInputType.visiblePassword,
//                 //   suffixIcon: IconButton(
//                 //     icon: Icon(controller.isPasswordHidden.value ? Icons.visibility_off : Icons.visibility),
//                 //     onPressed: controller.togglePasswordVisibility,
//                 //   ),
//                 // )),
//                  SizedBox(height: Dimensions.px32.h),
//
//                 // Section: User Type & Status
//                 _buildSectionTitle(AppString.userRole),
//                 SizedBox(height: Dimensions.px12.h),
//                 _buildDropdown<String>(
//                   label: AppString.selectUserType,
//                   value: controller.selectedUserType.value,
//                   items: (SharedPreference.getUserRole() == "SUPER ADMIN" )? controller.superAdminAssignedRole :controller.userAdminAssignedRole,
//                   onChanged: (val) => controller.selectedUserType.value = val,
//                   validatorMessage: AppString.pleaseSelectUserType,
//                 ),
//                 SizedBox(height: Dimensions.px16.h),
//                 _buildDropdown<String>(
//                   label: AppString.selectStatus,
//                   value: controller.selectedStatus.value,
//                   items: controller.statusList,
//                   onChanged: (val) => controller.selectedStatus.value = val,
//                   validatorMessage: AppString.pleaseSelectStatus,
//                 ),
//                 SizedBox(height: Dimensions.px32.h),
//
//                 // Section: Organization Info
//                 _buildSectionTitle(AppString.organizationDetails),
//                  SizedBox(height: Dimensions.px12.h),
//                 _buildDropdown<OrganizationResult>(
//                   label: AppString.selectOrganization,
//                   value: controller.selectedOrganization.value,
//                   items: controller.organizationList,
//                   display: (org) => org.organizationName ?? '',
//                   onChanged: controller.onOrganizationSelected,
//                   validatorMessage: AppString.pleaseSelectOrganization,
//                 ),
//                 SizedBox(height: Dimensions.px16.h),
//                 _buildDropdown<BranchByOrg>(
//                   label: AppString.selectBranch,
//                   value: controller.selectedBranch.value,
//                   items: controller.branchList,
//                   display: (branch) => branch.branchName  ?? 'No Data',
//                   onChanged: controller.onBranchSelected,
//                   validatorMessage: AppString.pleaseSelectBranch,
//                 ),
//                 SizedBox(height: Dimensions.px16.h),
//                 _buildDropdown<DepartmentsByBranch>(
//                   label: AppString.selectDepartment,
//                   value: controller.selectedDepartment.value,
//                   items: controller.departmentList,
//                   display: (dept) => dept.departmentName ?? "No Data",
//                   onChanged: (val) => controller.selectedDepartment.value = val,
//                   validatorMessage: AppString.pleaseSelectDepartment,
//                 ),
//
//                  SizedBox(height: Dimensions.px40.h),
//
//                 // Submit Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: Dimensions.px50.h,
// //                   child: ElevatedButton.icon(
// //                     onPressed: () {print("object");
// //                     String accessToken = SharedPreference.accessToken();
// // print(accessToken);
// //                     if (_formKey.currentState!.validate()) {
// //                         print("mnmnmnmm");
// //                         widget.isEdit == true ? controller.updateUser(widget.user!) : controller.createUser();
// //                       }
// //                     },
// //                     icon: const Icon(Icons.check_circle),
// //                     label: Text(widget.isEdit == true ? AppString.update : AppString.create),
// //                   ),
//                 child: ElevatedButton.icon(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       final userRequest = StandardUserRequest(
//                         userName: controller.nameController.text.trim(),
//                         email: controller.emailController.text.trim(),
//                         phone: controller.phoneController.text.trim(),
//                         userRole: controller.selectedUserType.value ?? "",
//                         status: controller.selectedStatus.value ?? "",
//                         companyId: controller.selectedOrganization.value?.id ?? "",
//                         branchId: controller.selectedBranch.value?.id ?? "",
//                         departmentId: controller.selectedDepartment.value?.id ?? "",
//                       );
//
//                       if (widget.isEdit == true && widget.user?.id != null) {
//                         controller.updateUser(widget.user!.id, userRequest);
//                       } else {
//                         controller.createUser();
//                       }
//                     }
//                   },
//                   icon: const Icon(Icons.check_circle),
//                   label: Text(widget.isEdit == true ? AppString.update : AppString.create),
//                 ),
//                 ),
//               ],
//             ),
//           ),
//         )),
//       ),
//     );
//   }
//
//   // Custom Section Title
//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(fontSize: Dimensions.px16.sp, fontWeight: FontWeight.bold, color: Colors.blueAccent),
//     );
//   }
//
//   // Custom Text Input Field
//   Widget _buildDropdown<T>({
//     required String label,
//     required T? value,
//     required List<T> items,
//     String Function(T)? display,
//     required void Function(T?)? onChanged,
//     required String validatorMessage,
//   }) {
//     return DropdownButtonFormField<T>(
//       value: value,
//       isExpanded: true,
//       decoration: InputDecoration(
//         labelText: label,
//         border: const OutlineInputBorder(),
//       ),
//       items: items.map((item) {
//         return DropdownMenuItem<T>(
//           value: item,
//           child: Text(display != null ? display(item) : item.toString()),
//         );
//       }).toList(),
//       onChanged: onChanged,
//       validator: (val) => val == null ? validatorMessage : null,
//     );
//   }
// }
//
// // class CreateUserPage extends StatefulWidget {
// //   final UserModel? user;
// //   final bool? isEdit;
// //
// //   const CreateUserPage({super.key, this.user, this.isEdit});
// //
// //   @override
// //   State<CreateUserPage> createState() => _CreateUserPageState();
// // }
// //
// // class _CreateUserPageState extends State<CreateUserPage> {
// //   late UserController controller;
// //   final _formKey = GlobalKey<FormState>();
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     controller = Get.find<UserController>();
// //
// //     // Handle editing scenario
// //     if (widget.user != null && widget.isEdit == true) {
// //       controller.populateFieldsForEdit(widget.user!);
// //     } else {
// //       controller.clearFields();
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     controller.clearFields(); // So fields are reset when returning
// //     super.dispose();
// //   }
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text(AppString.createUser)),
// //       body: Padding(
// //         padding:  EdgeInsets.all(Dimensions.px20.r),
// //         child: Form(
// //           key: _formKey,
// //           child: ListView(
// //             children: [
// //               SizedBox(height: Dimensions.px20.h ),
// //               CustomInputField(
// //                 controller: controller.nameController,
// //                 label: AppString.userName,
// //                 inputType: TextInputType.name,
// //                 validator: Validators.validateName,
// //               ),
// //               SizedBox(height: Dimensions.px20.h ),
// //               CustomInputField(
// //                 controller: controller.phoneController,
// //                 label: AppString.phone,
// //                 inputType: TextInputType.phone,
// //                 validator: Validators.validatePhone,
// //               ),
// //               SizedBox(height: Dimensions.px20.h ),
// //               CustomInputField(
// //                 controller: controller.emailController,
// //                 label: AppString.email,
// //                 inputType: TextInputType.emailAddress,
// //                 validator: Validators.validateEmail,
// //               ),
// //               SizedBox(height: Dimensions.px20.h ),
// //            Obx( ()=>   CustomInputField(
// //                 controller: controller.passwordController,
// //                 label: AppString.password,
// //                 inputType: TextInputType.text,
// //                 isObscure: controller.isPasswordHidden.value,
// //                 suffixIcon:  IconButton(
// //                   icon: Icon(controller.isPasswordHidden.value
// //                       ? Icons.visibility_off
// //                       : Icons.visibility),
// //                   onPressed: controller.togglePasswordVisibility,
// //                 ),
// //                 validator: Validators.validatePassword,
// //               )),
// //               SizedBox(height: Dimensions.px20.h ), // User Type Dropdown
// //               Obx(() => DropdownButtonFormField<String>(
// //                 value: controller.selectedUserType.value,
// //                 isExpanded: true,
// //                 decoration: const InputDecoration(
// //                   labelText: "",
// //                   border: OutlineInputBorder(),
// //                 ),
// //                 hint: const Text(AppString.selectUserType),
// //                 items: controller.userTypes
// //                     .map((type) => DropdownMenuItem(value: type, child: Text(type)))
// //                     .toList(),
// //                 onChanged: (val) => controller.selectedUserType.value = val,
// //                 validator: (val) => val == null ? AppString.pleaseSelectUserType : null,
// //               )),
// //               SizedBox(height: Dimensions.px20.h ),
// // // Status Dropdown
// //               Obx(() => DropdownButtonFormField<String>(
// //                 value: controller.selectedStatus.value,
// //                 isExpanded: true,
// //                 decoration: const InputDecoration(
// //                   border: OutlineInputBorder(),
// //                   labelText: AppString.status,
// //                 ),
// //                 hint: const Text(AppString.selectStatus),
// //                 items: controller.statusList
// //                     .map((status) => DropdownMenuItem(value: status, child: Text(status)))
// //                     .toList(),
// //                 onChanged: (val) => controller.selectedStatus.value = val,
// //                 validator: (val) => val == null ? AppString.pleaseSelectStatus : null,
// //               )),
// //               SizedBox(height: Dimensions.px30.h ),
// //               // Organization Dropdown
// //               Obx(() => DropdownButtonFormField<Organization>(
// //                 value: controller.selectedOrganization.value,
// //                 isExpanded: true,
// //                 decoration: const InputDecoration(
// //                   labelText: AppString.selectOrganization,
// //                   border: OutlineInputBorder(),
// //                 ),
// //                 items: controller.organizations
// //                     .map((org) => DropdownMenuItem(
// //                   value: org,
// //                   child: Text(org.name),
// //                 ))
// //                     .toList(),
// //                 onChanged: controller.onOrganizationSelected,
// //                 validator: (val) =>
// //                 val == null ?AppString.pleaseSelectOrganization: null,
// //               )),
// //               SizedBox(height: Dimensions.px20.h ),
// //               // Branch Dropdown
// //               Obx(() => DropdownButtonFormField<Branch>(
// //                 value: controller.selectedBranch.value,
// //                 isExpanded: true,
// //                 decoration: const InputDecoration(
// //                   labelText: AppString.selectBranch,
// //                   border: OutlineInputBorder(),
// //                 ),
// //                 hint: const Text(AppString.selectBranch),
// //                 items: controller.filteredBranches
// //                     .map((branch) => DropdownMenuItem(
// //                   value: branch,
// //                   child: Text(branch.name),
// //                 ))
// //                     .toList(),
// //                 onChanged: controller.onBranchSelected,
// //                 validator: (val) =>
// //                 val == null ? AppString.pleaseSelectBranch : null,
// //               )),
// //               SizedBox(height: Dimensions.px20.h ),
// //               // Department Dropdown
// //               Obx(() => DropdownButtonFormField<Department>(
// //                 value: controller.selectedDepartment.value,
// //                 isExpanded: true,
// //                 decoration: const InputDecoration(
// //                   labelText: AppString.selectDepartment,
// //                   border: OutlineInputBorder(),
// //                 ),
// //                 hint: const Text(AppString.selectDepartment),
// //                 items: controller.filteredDepartments
// //                     .map((dept) => DropdownMenuItem(
// //                   value: dept,
// //                   child: Text(dept.name),
// //                 ))
// //                     .toList(),
// //                 onChanged: (val) =>
// //                 controller.selectedDepartment.value = val,
// //                 validator: (val) =>
// //                 val == null ? AppString.pleaseSelectDepartment : null,
// //               )),
// //               SizedBox(height: Dimensions.px30.h ),
// //               Obx(() => controller.isLoading.value
// //                   ? const Center(child: CircularProgressIndicator())
// //                   : ElevatedButton(
// //                 onPressed: () {
// //                   if (_formKey.currentState!.validate()) {
// //                     if (widget.user != null) {
// //                       controller.updateUser(widget.user!);
// //                     } else {
// //                       controller.addUser();
// //                     }
// //                   }
// //                 },
// //                 child: Text(widget.isEdit == true? AppString.update : AppString.create),
// //                 // onPressed: () {
// //                 //   if (_formKey.currentState!.validate()) {
// //                 //     controller.addUser();
// //                 //   }
// //                 // },
// //               )),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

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

  //
  // @override
  // void initState() {
  //   super.initState();
  //   controller = Get.find<UserController>();
  //
  //
  //   // WidgetsBinding.instance.addPostFrameCallback((_) async {
  //   //   if (widget.user != null && widget.isEdit == true) {
  //   //     await controller.populateFieldsForEdit(widget.user!);
  //   //   }
  //   // });
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     if (widget.user != null && widget.isEdit == true) {
  //       await controller.populateFieldsForEdit(widget.user!);
  //     } else {
  //       controller.clearFields();
  //
  //       if (controller.selectedOrganization.value != null) {
  //         await controller.fetchBranchByOrgId(controller.selectedOrganization.value!.id.toString());
  //       }
  //     }
  //   });
  // }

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
                      // Text(
                      //   widget.isEdit == true
                      //       ? AppString.updateUserDetails
                      //       : AppString.fillUserInformation,
                      //   style: Theme.of(context).textTheme.bodyMedium,
                      // ),
                      // SizedBox(height: Dimensions.px24.h),
                      // _buildSectionTitle(AppString.basicInformation),
                      // SizedBox(height: Dimensions.px12.h),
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
                      // Obx(() => CustomInputField(
                      //   controller: controller.nameController,
                      //   //label: AppString.userName,
                      //   inputType: TextInputType.name,
                      //   errorText: controller.userNameError.value.isEmpty ? null : controller.userNameError.value,
                      //   onChanged: (val) {
                      //     controller.isNameDirty.value = true;
                      //     controller.userNameError.value = Validators.validateName(val, AppString.userName, 3) ?? '';
                      //   },
                      //   validator: (val) => Validators.validateName(val, AppString.userName, 3),
                      //   hintText: " Enter User Name",
                      // )),

                      // CustomInputField(
                      //     controller: controller.nameController,
                      //     label: AppString.userName,
                      //     inputType: TextInputType.name,
                      //   validator: (val) => Validators.validateName(val, AppString.userName, 3),
                      //   // validator: Validators.validateName
                      //
                      // ),
                      SizedBox(height: Dimensions.px12.h),
                      // CustomInputField(
                      //     controller: controller.phoneController,
                      //     label: AppString.phone,
                      //     inputType: TextInputType.phone,
                      //     validator: Validators.validatePhone,
                      //     maxLength: 10),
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
                                true), // ✅ disable only when editing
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

                      // CustomInputField(
                      //     controller: controller.emailController,
                      //     label: AppString.email,
                      //     inputType: TextInputType.emailAddress,
                      //     validator: Validators.validateEmail),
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
                      // _buildDropdown<String>(
                      //   label: AppString.selectUserType,
                      //   value: controller.selectedUserType.value,
                      //   items: controller.superAdminAssignedRole,
                      //   onChanged: (val) => controller.selectedUserType.value = val,
                      //   validatorMessage: AppString.pleaseSelectUserType,
                      // ),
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
                      // _buildDropdown<String>(
                      //   label: AppString.selectStatus,
                      //   value: controller.selectedStatus.value,
                      //   items: controller.statusList,
                      //   onChanged: (val) => controller.selectedStatus.value = val,
                      //   validatorMessage: AppString.pleaseSelectStatus,
                      // ),

                      // SizedBox(height: Dimensions.px32.h),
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
                      //   display: (org) => org.organizationName ?? '',
                      //   onChanged: controller.onOrganizationSelected,
                      //   validatorMessage: AppString.pleaseSelectOrganization,
                      // ),
                      // SizedBox(height: Dimensions.px16.h),
                      // _buildDropdown<BranchByOrg>(
                      //   label: AppString.selectBranch,
                      //   value: controller.selectedBranch.value,
                      //   items: controller.branchList,
                      //   display: (branch) => branch.branchName ?? 'No Data',
                      //   onChanged: controller.onBranchSelected,
                      //   validatorMessage: AppString.pleaseSelectBranch,
                      // ),
                      // SizedBox(height: Dimensions.px16.h),
                      // _buildDropdown<DepartmentsByBranch>(
                      //   label: AppString.selectDepartment,
                      //   value: controller.selectedDepartment.value,
                      //   items: controller.departmentList,
                      //   display: (dept) => dept.departmentName ?? "No Data",
                      //   onChanged: (val) => controller.selectedDepartment.value = val,
                      //   validatorMessage: AppString.pleaseSelectDepartment,
                      // ),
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
                        // Obx(() => _buildDropdown<DepartmentsByBranch>(
                        //   //label: AppString.selectDepartment,
                        //   value: controller.selectedDepartment.value,
                        //   items: controller.departmentList,
                        //   display: (dept) => dept.departmentName ?? "No Data",
                        //   onChanged: (val) {
                        //     controller.selectedDepartment.value = val;
                        //     controller.departmentError.value = '';
                        //   },
                        //   errorText: controller.departmentError.value,
                        //   validatorMessage: AppString.pleaseSelectDepartment,
                        //     hintText: 'Select Department'
                        // )),
                        Obx(() {
                          final departments = controller.departmentList;
                          if (departments.length == 1 &&
                              controller.selectedDepartment.value == null) {
                            controller.selectedDepartment.value =
                                departments.first;
                          }
                          final selectedDept =
                              controller.selectedDepartment.value;

                          if (departments.length == 1) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  style: const TextStyle(
                                    fontWeight:
                                        FontWeight.bold, // 🔹 Make text bold
                                  ),
                                  //enabled: false,
                                  initialValue:
                                      departments.first.departmentName ?? 'N/A',
                                  decoration: InputDecoration(
                                    focusColor: Colors.blue,
                                    filled: true,
                                    fillColor: Colors.blue.shade50,
                                    //labelText: AppString.selectDepartment,
                                    border: OutlineInputBorder(),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: const BorderSide(
                                          color: Colors.blue, width: 2),
                                    ),
                                  ),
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

                        // SizedBox(height: Dimensions.px16.h),
                        // _buildDropdown<BranchByOrg>(
                        //   label: AppString.selectBranch,
                        //   value: controller.selectedBranch.value,
                        //   items: controller.branchList,
                        //   display: (branch) => branch.branchName ?? 'No Data',
                        //   onChanged: controller.onBranchSelected,
                        //   validatorMessage: AppString.pleaseSelectBranch,
                        // ),
                        // SizedBox(height: Dimensions.px16.h),
                        // _buildDropdown<DepartmentsByBranch>(
                        //   label: AppString.selectDepartment,
                        //   value: controller.selectedDepartment.value,
                        //   items: controller.departmentList,
                        //   display: (dept) => dept.departmentName ?? "No Data",
                        //   onChanged: (val) => controller.selectedDepartment.value = val,
                        //   validatorMessage: AppString.pleaseSelectDepartment,
                        // ),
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

                            // ✅ Check if any error still exists
                            if (controller.userNameError.value.isNotEmpty ||
                                controller.phoneError.value.isNotEmpty ||
                                controller.emailError.value.isNotEmpty ||
                                controller.userTypeError.value.isNotEmpty ||
                                controller.statusError.value.isNotEmpty ||
                                controller.branchError.value.isNotEmpty ||
                                controller.departmentError.value.isNotEmpty) {
                              return; // 🔴 Stop if errors are there
                            }

                            // ✅ Proceed with request creation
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
                              // Check if changed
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
                                Helper.showSnackBar(
                                    title: "No Changes",
                                    message: "No changes made to User");
                                return;
                              }

                              controller.updateUser(original.id, userRequest);
                            } else {
                              controller.createUser();
                            }
                          },
                          // onPressed: () {
                          //   if (!_formKey.currentState!.validate()) return;
                          //
                          //   final userRequest = StandardUserRequest(
                          //     userName: controller.nameController.text.trim(),
                          //     email: controller.emailController.text.trim(),
                          //     phone: controller.phoneController.text.trim(),
                          //     userRole: controller.selectedUserType.value ?? "",
                          //     status: controller.selectedStatus.value ?? "",
                          //     companyId: controller.selectedOrganization.value?.id ?? "",
                          //     branchId: controller.selectedBranch.value?.id ?? "",
                          //     departmentId: controller.selectedDepartment.value?.id ?? "",
                          //   );
                          //
                          //   if (widget.isEdit == true && widget.user?.id != null) {
                          //     final original = widget.user!;
                          //
                          //     final bool isChanged =
                          //         original.userName != controller.nameController.text.trim() ||
                          //             original.email != controller.emailController.text.trim() ||
                          //             original.phone != controller.phoneController.text.trim() ||
                          //             original.userRole != controller.selectedUserType.value ||
                          //             original.status != controller.selectedStatus.value ||
                          //             (original.company?.id ?? '') != controller.selectedOrganization.value?.id ||
                          //             (original.branch?.id ?? '') != controller.selectedBranch.value?.id ||
                          //             (original.department?.id ?? '') != controller.selectedDepartment.value?.id;
                          //
                          //     if (!isChanged) {
                          //       Get.back(); // Close the form
                          //       Helper.showSnackBar(
                          //         title: "No Changes",
                          //         message: "No changes made to User",
                          //       );
                          //       return;
                          //     }
                          //
                          //     controller.updateUser(original.id, userRequest);
                          //   } else {
                          //     controller.createUser();
                          //   }
                          // },
                          //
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

// Widget _buildDropdown<T>({
  //   required String label,
  //   required T? value,
  //   required List<T> items,
  //   String Function(T)? display,
  //   required void Function(T?)? onChanged,
  //   required String validatorMessage,
  //   String? errorText,
  // }) {
  //   return DropdownButtonFormField<T>(
  //     value: value,
  //     isExpanded: true,
  //     isDense: true,
  //     decoration: InputDecoration(
  //       filled: true,
  //       fillColor: Colors.blue.shade50,
  //       labelText: label,
  //       border: const OutlineInputBorder(),
  //       errorText: errorText?.isEmpty ?? true ? null : errorText,
  //     ),
  //     items: items.map((item) {
  //       return DropdownMenuItem<T>(
  //         value: item,
  //         child: Text(display != null ? display(item) : item.toString()),
  //       );
  //     }).toList(),
  //     onChanged: onChanged,
  //     validator: (val) => val == null ? validatorMessage : null,
  //   );
  // }
}

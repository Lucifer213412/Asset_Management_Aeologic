import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/domain/model/create_user/create_user_model.dart';
import 'package:assest_managment/persentation/view/user_info/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


class CreateUserPage extends StatelessWidget {
  final controller = Get.find<UserController>();
  final _formKey = GlobalKey<FormState>();

  final UserModel? user;
  CreateUserPage({super.key, this.user});


  @override
  Widget build(BuildContext context) {
    if (user != null) {
      controller.populateFieldsForEdit(user!);
    }
    return Scaffold(
      appBar: AppBar(title: const Text(AppString.createUser)),
      body: Padding(
        padding:  EdgeInsets.all(Dimensions.px20.r),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              SizedBox(height: Dimensions.px20.h ),
              CustomInputField(
                controller: controller.nameController,
                label: AppString.userName,
                inputType: TextInputType.name,
                validator: Validators.validateName,
              ),
              SizedBox(height: Dimensions.px20.h ),
              CustomInputField(
                controller: controller.phoneController,
                label: AppString.phone,
                inputType: TextInputType.phone,
                validator: Validators.validatePhone,
              ),
              SizedBox(height: Dimensions.px20.h ),
              CustomInputField(
                controller: controller.emailController,
                label: AppString.email,
                inputType: TextInputType.emailAddress,
                validator: Validators.validateEmail,
              ),
              SizedBox(height: Dimensions.px20.h ),
           Obx( ()=>   CustomInputField(
                controller: controller.passwordController,
                label: AppString.password,
                inputType: TextInputType.text,
                isObscure: controller.isPasswordHidden.value,
                suffixIcon:  IconButton(
                  icon: Icon(controller.isPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility),
                  onPressed: controller.togglePasswordVisibility,
                ),
                validator: Validators.validatePassword,
              )),
              SizedBox(height: Dimensions.px20.h ), // User Type Dropdown
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedUserType.value,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: "",
                  border: OutlineInputBorder(),
                ),
                hint: const Text(AppString.selectUserType),
                items: controller.userTypes
                    .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (val) => controller.selectedUserType.value = val,
                validator: (val) => val == null ? AppString.pleaseSelectUserType : null,
              )),
              SizedBox(height: Dimensions.px20.h ),
// Status Dropdown
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedStatus.value,
                isExpanded: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: AppString.status,
                ),
                hint: const Text(AppString.selectStatus),
                items: controller.statusList
                    .map((status) => DropdownMenuItem(value: status, child: Text(status)))
                    .toList(),
                onChanged: (val) => controller.selectedStatus.value = val,
                validator: (val) => val == null ? AppString.pleaseSelectStatus : null,
              )),
              SizedBox(height: Dimensions.px30.h ),
              // Organization Dropdown
              Obx(() => DropdownButtonFormField<Organization>(
                value: controller.selectedOrganization.value,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: AppString.selectOrganization,
                  border: OutlineInputBorder(),
                ),
                items: controller.organizations
                    .map((org) => DropdownMenuItem(
                  value: org,
                  child: Text(org.name),
                ))
                    .toList(),
                onChanged: controller.onOrganizationSelected,
                validator: (val) =>
                val == null ?AppString.pleaseSelectOrganization: null,
              )),
              SizedBox(height: Dimensions.px20.h ),
              // Branch Dropdown
              Obx(() => DropdownButtonFormField<Branch>(
                value: controller.selectedBranch.value,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: AppString.selectBranch,
                  border: OutlineInputBorder(),
                ),
                hint: const Text(AppString.selectBranch),
                items: controller.filteredBranches
                    .map((branch) => DropdownMenuItem(
                  value: branch,
                  child: Text(branch.name),
                ))
                    .toList(),
                onChanged: controller.onBranchSelected,
                validator: (val) =>
                val == null ? AppString.pleaseSelectBranch : null,
              )),
              SizedBox(height: Dimensions.px20.h ),
              // Department Dropdown
              Obx(() => DropdownButtonFormField<Department>(
                value: controller.selectedDepartment.value,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: AppString.selectDepartment,
                  border: OutlineInputBorder(),
                ),
                hint: const Text(AppString.selectDepartment),
                items: controller.filteredDepartments
                    .map((dept) => DropdownMenuItem(
                  value: dept,
                  child: Text(dept.name),
                ))
                    .toList(),
                onChanged: (val) =>
                controller.selectedDepartment.value = val,
                validator: (val) =>
                val == null ? AppString.pleaseSelectDepartment : null,
              )),
              SizedBox(height: Dimensions.px30.h ),
              Obx(() => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (user != null) {
                      controller.updateUser(user!);
                    } else {
                      controller.addUser();
                    }
                  }
                },
                child: Text(user != null ? AppString.update : AppString.create),
                // onPressed: () {
                //   if (_formKey.currentState!.validate()) {
                //     controller.addUser();
                //   }
                // },
              )),
            ],
          ),
        ),
      ),
    );
  }
}

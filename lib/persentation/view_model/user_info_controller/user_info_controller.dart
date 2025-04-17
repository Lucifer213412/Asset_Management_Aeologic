import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/data/service/user_service.dart';
import 'package:assest_managment/domain/model/create_user/create_user_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class UserController extends GetxController {
  var userList = <UserModel>[].obs;
  var isLoading = false.obs;

  // Form controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Static Dropdown Lists (Simulated)
  var organizations = <Organization>[
    Organization(id: 1, name: 'Org A'),
    Organization(id: 2, name: 'Org B'),
  ].obs;

  var branches = <Branch>[
    Branch(id: 1, name: 'Branch A1', organizationId: 1),
    Branch(id: 2, name: 'Branch A2', organizationId: 1),
    Branch(id: 3, name: 'Branch B1', organizationId: 2),
  ].obs;

  var departments = <Department>[
    Department(id: 1, name: 'Dept A1', branchId: 1),
    Department(id: 2, name: 'Dept A2', branchId: 2),
    Department(id: 3, name: 'Dept B1', branchId: 3),
  ].obs;

  final userTypes = ["Super Admin", "Admin", "User"];
  final statusList = ["Active", "Inactive"];

  // Dropdown Selections
  var selectedOrganization = Rxn<Organization>();
  var selectedBranch = Rxn<Branch>();
  var selectedDepartment = Rxn<Department>();
  var selectedUserType = RxnString();
  var selectedStatus = RxnString();

  final isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }


  // Get filtered branches based on selected organization
  List<Branch> get filteredBranches => branches
      .where((b) => b.organizationId == selectedOrganization.value?.id)
      .toList();

  // Get filtered departments based on selected branch
  List<Department> get filteredDepartments => departments
      .where((d) => d.branchId == selectedBranch.value?.id)
      .toList();

  // Handle organization dropdown change
  void onOrganizationSelected(Organization? org) {
    selectedOrganization.value = org;
    selectedBranch.value = null;
    selectedDepartment.value = null;
  }

  // Handle branch dropdown change
  void onBranchSelected(Branch? branch) {
    selectedBranch.value = branch;
    selectedDepartment.value = null;
  }

  // Add user after validation
  void addUser() async {
    if (!GetUtils.isEmail(emailController.text.trim())) {
      showErrorSnackBar(message: AppString.invalidEmail);
      return;
    }

    if (passwordController.text.length < 6) {
      showErrorSnackBar(message: AppString.enterValidPassword);
      return;
    }

    if (selectedOrganization.value == null ||
        selectedBranch.value == null ||
        selectedDepartment.value == null ||
        selectedUserType.value == null ||
        selectedStatus.value == null) {
      showErrorSnackBar(message: AppString.completeAllDetails);
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 800));

    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch,
      userName: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text.trim(),
      organizationId: selectedOrganization.value!.id,
      branchId: selectedBranch.value!.id,
      departmentId: selectedDepartment.value!.id,
      userType: selectedUserType.value!,
      status: selectedStatus.value!,
    );

    await UserService.addUser(newUser);
    userList.add(newUser);
    clearFields();
    isLoading.value = false;
    Get.back();
    showSuccessSnackBar(message: AppString.userAddedSuccessfully);
  }

  void deleteUser(int id) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    userList.removeWhere((user) => user.id == id);
    isLoading.value = false;
    showSuccessSnackBar(message: AppString.userDeletedSuccessfully);
  }

  void populateFieldsForEdit(UserModel user) {
    nameController.text = user.userName;
    emailController.text = user.email;
    phoneController.text = user.phone;
    passwordController.text = user.password;
    selectedOrganization.value = organizations.firstWhere((org) => org.id == user.organizationId);
    selectedBranch.value = branches.firstWhere((b) => b.id == user.branchId);
    selectedDepartment.value = departments.firstWhere((d) => d.id == user.departmentId);
    selectedUserType.value = user.userType;
    selectedStatus.value = user.status;
  }

  void updateUser(UserModel oldUser) async {
    if (!GetUtils.isEmail(emailController.text.trim())) {
      showErrorSnackBar(message: AppString.invalidEmail);
      return;
    }

    if (selectedOrganization.value == null ||
        selectedBranch.value == null ||
        selectedDepartment.value == null ||
        selectedUserType.value == null ||
        selectedStatus.value == null) {
      showSuccessSnackBar(message: AppString.completeAllDetails);
      return;
    }

    isLoading.value = true;

    final updatedUser = UserModel(
      id: oldUser.id,
      userName: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text.trim(),
      organizationId: selectedOrganization.value!.id,
      branchId: selectedBranch.value!.id,
      departmentId: selectedDepartment.value!.id,
      userType: selectedUserType.value!,
      status: selectedStatus.value!,
    );

    int index = userList.indexWhere((u) => u.id == oldUser.id);
    if (index != -1) {
      userList[index] = updatedUser;
    }

    clearFields();
    isLoading.value = false;
    Get.back();
    showSuccessSnackBar(message: AppString.userEditSuccessfully);
  }


  // Reset form state
  void clearFields() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    selectedOrganization.value = null;
    selectedBranch.value = null;
    selectedDepartment.value = null;
    selectedUserType.value = null;
    selectedStatus.value = null;
  }

  // Fetch initial dummy users
  Future<void> fetchUsers() async {
    isLoading.value = true;
    userList.value = await UserService.fetchUsers();
    isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

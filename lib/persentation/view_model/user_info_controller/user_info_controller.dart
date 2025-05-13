import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/user_service.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_request_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class UserController extends BaseController {
  final dummyUserList = <DummyUserModel>[].obs;
  final userList = <UserListModel>[].obs;
  final createUserList = <CreateUserRequest?>[].obs;
  UserService userService = UserService();
 // final isLoading = false.obs;

  // Form Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Static Dropdown Data
  final organizations = <Organization>[
    Organization(id: 1, name: 'Org A'),
    Organization(id: 2, name: 'Org B'),
  ].obs;

  final branches = <Branch>[
    Branch(id: 1, name: 'Branch A1', organizationId: 1),
    Branch(id: 2, name: 'Branch A2', organizationId: 1),
    Branch(id: 3, name: 'Branch B1', organizationId: 2),
  ].obs;

  final departments = <Department>[
    Department(id: 1, name: 'Dept A1', branchId: 1),
    Department(id: 2, name: 'Dept A2', branchId: 2),
    Department(id: 3, name: 'Dept B1', branchId: 3),
  ].obs;

  final userTypes = ["Super Admin", "Admin", "User"];
  final statusList = ["Active", "Inactive"];

  // Selected Dropdowns
  final selectedOrganization = Rxn<Organization>();
  final selectedBranch = Rxn<Branch>();
  final selectedDepartment = Rxn<Department>();
  final selectedUserType = RxnString();
  final selectedStatus = RxnString();

  final isPasswordHidden = true.obs;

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

  // Visibility Toggle
  void togglePasswordVisibility() => isPasswordHidden.toggle();

  // Fetch Dummy Data
  Future<void> fetchUsers() async {
    showLoader();
    try {
      // Fetch user list from the service
      dummyUserList.value = await UserService.fetchUsers();
      final List<UserListModel> users = await userService.getUserList();

      // Update observable list
      userList.value = users;

      AppLogger.log("Fetched ${users.length} users successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  // Form Utilities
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

  // Handle Dropdown Changes
  void onOrganizationSelected(Organization? org) {
    selectedOrganization.value = org;
    selectedBranch.value = null;
    selectedDepartment.value = null;
  }

  void onBranchSelected(Branch? branch) {
    selectedBranch.value = branch;
    selectedDepartment.value = null;
  }

  List<Branch> get filteredBranches =>
      branches.where((b) => b.organizationId == selectedOrganization.value?.id).toList();

  List<Department> get filteredDepartments =>
      departments.where((d) => d.branchId == selectedBranch.value?.id).toList();

  // CRUD Operations
  Future<void> createUser() async {
    if (!_validateForm(isEdit: false)) return;

    showLoader();
    try {
      final CreateUserRequest newUser = _createUser();
    final CreateUserResponse? createUserResponse =   await userService.createUser(newUser);
     // createUserList.add(newUser);

      if (createUserResponse != null ) {
        clearFields();
        hideLoader();
        Get.back();
        showSuccessSnackBar(message: AppString.userAddedSuccessfully);

      } else {
        clearFields();
        hideLoader();
        showErrorSnackBar(message: AppString.defaultErrorMessage);

        // If null or missing token, assume error already shown in service
        AppLogger.log("create User failed");
      }
    } catch (e) {
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      AppLogger.logError("Unexpected create user error: $e");
    } finally {
      hideLoader();
    }

  }

  Future<void> updateUser(DummyUserModel oldUser) async {
    if (!_validateForm(isEdit: true)) return;

    showLoader();
    await Future.delayed(const Duration(milliseconds: 800));

    final updatedUser = _createUserModel(id: oldUser.id);
    final index = dummyUserList.indexWhere((u) => u.id == oldUser.id);
    if (index != -1) {
      dummyUserList[index] = updatedUser;
    }

    clearFields();
    hideLoader();
    Get.back();
    showSuccessSnackBar(message: AppString.userEditSuccessfully);
  }

  Future<void> deleteUser(int id) async {
    showLoader();
    await Future.delayed(const Duration(milliseconds: 500));
    dummyUserList.removeWhere((u) => u.id == id);
    hideLoader();
    showSuccessSnackBar(message: AppString.userDeletedSuccessfully);
  }

  void populateFieldsForEdit(DummyUserModel user) {
    nameController.text = user.userName;
    emailController.text = user.email;
    phoneController.text = user.phone;
    passwordController.text = user.password;

    selectedOrganization.value =
        organizations.firstWhereOrNull((org) => org.id == user.organizationId);
    onOrganizationSelected(selectedOrganization.value);

    selectedBranch.value =
        branches.firstWhereOrNull((b) => b.id == user.branchId);
    onBranchSelected(selectedBranch.value);

    selectedDepartment.value =
        departments.firstWhereOrNull((d) => d.id == user.departmentId);

    selectedUserType.value = user.userType;
    selectedStatus.value = user.status;
  }

  // Helpers
  bool _validateForm({required bool isEdit}) {
    if (!GetUtils.isEmail(emailController.text.trim())) {
      showErrorSnackBar(message: AppString.invalidEmail);
      return false;
    }

    // if (!isEdit && passwordController.text.length < 6) {
    //   showErrorSnackBar(message: AppString.enterValidPassword);
    //   return false;
    // }

    if (selectedOrganization.value == null ||
        selectedBranch.value == null ||
        selectedDepartment.value == null ||
        selectedUserType.value == null ||
        selectedStatus.value == null) {
      showErrorSnackBar(message: AppString.completeAllDetails);
      return false;
    }

    return true;
  }

  DummyUserModel _createUserModel({int? id}) {
    return DummyUserModel(
      id: id ?? DateTime.now().millisecondsSinceEpoch,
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
  }
  CreateUserRequest _createUser() {
    return CreateUserRequest(
    //  id: id ?? DateTime.now().millisecondsSinceEpoch,
      userName: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
     // password: passwordController.text.trim(),
      companyId: selectedOrganization.value!.id.toString(),
      branchId: selectedBranch.value!.id.toString(),
      departmentId: selectedDepartment.value!.id.toString(),
      userRole: selectedUserType.value!,
      status: selectedStatus.value!,
    );
  }
}

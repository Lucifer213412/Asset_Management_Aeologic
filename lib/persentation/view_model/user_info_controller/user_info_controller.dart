import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/data/service/user_service.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart'
    as fetch_org;
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart'
    as org_resp;
import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/user/update_user/update_user_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart';

class UserController extends BaseController {
  final userList = <UserListModel>[].obs;
  final selectedOrganization = Rxn<fetch_org.OrganizationResult>();
  final organizationList = <org_resp.OrganizationResult>[].obs;
  final fetchOrganizationList = <fetch_org.OrganizationResult>[].obs;
  final branchList = <BranchByOrg>[].obs;
  final departmentList = <DepartmentsByBranch>[].obs;

  final UserService userService = UserService();
  final OrganizationService organizationService = OrganizationService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final superAdminAssignedRole = [
    "ADMIN",
    "MANAGER",
    "USER",
  ];
  final userAdminAssignedRole = ["MANAGER", "USER"];
  final statusList = ["ACTIVE", "IN_ACTIVE"];

  final selectedBranch = Rxn<BranchByOrg>();
  final selectedDepartment = Rxn<DepartmentsByBranch>();
  final selectedUserType = RxnString();
  final selectedStatus = RxnString();

  final isPasswordHidden = true.obs;

  final TextEditingController userSearchController = TextEditingController();
  var isLoading = false.obs;
  var isDropdownLoading = false.obs;
  var isPaginationLoading = false.obs;

  final createdFrom = ''.obs;
  final createdTo = ''.obs;
  final selectedDate = ''.obs;

  final RxString userNameError = ''.obs;
  final RxString emailError = ''.obs;
  final RxString phoneError = ''.obs;
  final RxString userTypeError = ''.obs;
  final RxString statusError = ''.obs;
  final RxString branchError = ''.obs;
  final RxString departmentError = ''.obs;

  Rxn<UserListModel> selectedUser = Rxn<UserListModel>();

  final isNameDirty = false.obs;
  final isEmailDirty = false.obs;
  final isPhoneDirty = false.obs;

  final RxBool isFirstFetchDone = false.obs;

  ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int newcurrentPage = 1;
  int totalPages = 1;
  int totalUsers= 1;
  bool hasShownEndMessage = false;

  final RxBool isFormSubmitted = false.obs;

  @override
  void onInit() async {
    showLoader();
    super.onInit();
    nameController.addListener(_validateUserName);
    emailController.addListener(_validateEmail);
    phoneController.addListener(_validatePhone);
    await fetchTotalPages();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 50) {
        AppLogger.log("Pagination triggered");
        fetchUsers(isPagination: true);
      }
    });
    fetchUsers();
    await initializeOrganization();
  }

  void _validateUserName() {
    if (isNameDirty.value) {
      userNameError.value =
          Validators.validateName(nameController.text, "User Name", 3) ?? '';
    }
  }

  void _validateEmail() {
    if (isEmailDirty.value) {
      emailError.value = Validators.validateEmail(emailController.text) ?? '';
    }
  }

  void _validatePhone() {
    if (isPhoneDirty.value) {
      phoneError.value = Validators.validatePhone(phoneController.text) ?? '';
    }
  }

  @override
  void onClose() {
    nameController.removeListener(_validateUserName);
    emailController.removeListener(_validateEmail);
    phoneController.removeListener(_validatePhone);
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void>? fetchTotalPages() async {
    try {
      final UserListResponse? usersTotal = await userService.getUserList(
        search: '',
        page: currentPage,
        limit: 10,
        createdFrom: createdFrom.value.isNotEmpty ? createdFrom.value : null,
        createdTo: createdTo.value.isNotEmpty ? createdTo.value : null,
        selectedDate: selectedDate.value.isNotEmpty ? selectedDate.value : null,
      );
      if (usersTotal?.status == 200) {
        newcurrentPage = usersTotal?.data?.pagination?.totalPages ?? 1;
        AppLogger.log("Page: $currentPage / Total Pages: $totalPages");
      }
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: e.toString());
    }
  }
  Future<void>? fetchTotalUsers() async {
    try {
      final UserListResponse? usersTotal = await userService.getUserList(
        search: '',
        page: currentPage,
        limit: 1,
        createdFrom: createdFrom.value.isNotEmpty ? createdFrom.value : null,
        createdTo: createdTo.value.isNotEmpty ? createdTo.value : null,
        selectedDate: selectedDate.value.isNotEmpty ? selectedDate.value : null,
      );
      if (usersTotal?.status == 200) {
        totalUsers = usersTotal?.data?.pagination?.totalPages ?? 1;
        AppLogger.log("Page: $currentPage / Total Pages: $totalPages");
      }
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: e.toString());
    }
  }

  Future<void> fetchUsers(
      {String search = '', bool isPagination = false}) async {
    if (isPagination) {
      if (newcurrentPage<=1) return;
      isPaginationLoading.value = true;
      update();
    } else {
      isLoading.value = true;
      // newcurrentPage = 1;
      userList.clear();
    }

    try {
      final UserListResponse? users = await userService.getUserList(
        search: search,
        page: newcurrentPage,
        limit: 10,
        createdFrom: createdFrom.value.isNotEmpty ? createdFrom.value : null,
        createdTo: createdTo.value.isNotEmpty ? createdTo.value : null,
        selectedDate: selectedDate.value.isNotEmpty ? selectedDate.value : null,
      );
      if (users?.status == 200) {
        totalPages = users?.data?.pagination?.totalPages ?? 1;
        AppLogger.log("Page: $newcurrentPage / Total Pages: $totalPages");

        List<UserListModel>? reversedList =
            users?.data?.users!.reversed.toList();
        if (isPagination) {
          userList.addAll(reversedList ?? []);
        } else {
          userList.assignAll(reversedList ?? []);
        }
// if(newcurrentPage!=2&&newcurrentPage>2){
        newcurrentPage--;
// }
        // currentPage++;
        if (newcurrentPage<=1&& isPagination && !hasShownEndMessage) {
          hasShownEndMessage = true;
   
        }
      } else {
        //showErrorSnackBar(message: users?.message ?? '');
      }
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      print('fionally');
      isLoading.value = false;
      isPaginationLoading.value = false;
      isFirstFetchDone.value = true;
      update();
    }
  }

  Future<void> getAllOrganizations() async {
    showLoader();
    try {
      final response = await organizationService.getOrganizationList();
      organizationList.value = response.data.organizations;
    } catch (e) {
      AppLogger.logError("Error fetching organizations: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  void onOrganizationSelected(fetch_org.OrganizationResult? org) async {
    selectedOrganization.value = org;
    selectedBranch.value = null;
    selectedDepartment.value = null;
    branchList.clear();
    departmentList.clear();

    if (org != null) {
      await fetchBranchByOrgId(org.id.toString());
    }
  }

  void onBranchSelected(BranchByOrg? branch) async {
    selectedBranch.value = branch;
    selectedDepartment.value = null;
    departmentList.clear();

    if (branch == null || branch?.departments?.length == 0) {
      return;
    }
    await fetchDepartmentByBranchId(branch!.id.toString());
  }

  Future<void> fetchBranchByOrgId(String orgId) async {
    showLoader();
    try {
      final response = await userService.getBranchListByOrgID(orgId);
      //final response = await userService.getBranchByOrgId(orgId);
      branchList.value = response.data?.branches ?? [];
    } catch (e) {
      AppLogger.logError("Error fetching branches: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> fetchDepartmentByBranchId(
    String branchId, {
    String search = '',
    bool isPagination = false,
    int? page,
    int? limit,
  }) async {
    if (isPagination) {
      if (isPaginationLoading.value || currentPage > totalPages) return;
      isPaginationLoading.value = true;
      update();
    } else {
      isLoading.value = true;
      currentPage = 1;
      departmentList.clear();
      hasShownEndMessage = false;
    }

    try {
      final response = await userService.getDepartmentByBranchId(
        branchId,
        search: search,
        page: currentPage,
        limit: 10,
      );

      totalPages = response.data?.pagination?.totalPages ?? 1;

      if (isPagination) {
        departmentList.addAll(response.data?.departments ?? []);
      } else {
        departmentList.assignAll(response.data?.departments ?? []);
      }

      currentPage++;

      if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
        // hasShownEndMessage = true;
        // Optional: show message
        // Future.delayed(const Duration(milliseconds: 500), () {
        //   showSuccessSnackBar(message: "No more departments");
        // });
      }
    } catch (e) {
      AppLogger.logError("Error fetching departments by branch ID: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }

  void togglePasswordVisibility() => isPasswordHidden.toggle();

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
    branchList.clear();
    departmentList.clear();

    userNameError.value = '';
    emailError.value = '';
    phoneError.value = '';
    userTypeError.value = '';
    statusError.value = '';
    branchError.value = '';
    departmentError.value = '';

    isNameDirty.value = false;
    isEmailDirty.value = false;
    isPhoneDirty.value = false;
  }

  StandardUserRequest _createUser() {
    return StandardUserRequest(
      userName: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      companyId: selectedOrganization.value!.id.toString(),
      branchId: selectedBranch.value!.id.toString(),
      departmentId: selectedDepartment.value!.id.toString(),
      userRole: selectedUserType.value!,
      status: selectedStatus.value!,
    );
  }

  bool _validateForm({required bool isEdit}) {
    if (!GetUtils.isEmail(emailController.text.trim())) {
      showErrorSnackBar(message: AppString.invalidEmail);
      return false;
    }

    if (selectedBranch.value == null ||
        selectedDepartment.value == null ||
        selectedUserType.value == null ||
        selectedStatus.value == null) {
      showErrorSnackBar(message: AppString.completeAllDetails);
      return false;
    }

    return true;
  }

  Future<void> createUser() async {
    if (!_validateForm(isEdit: false)) return;

    showLoader();
    try {
      final newUser = _createUser();
      final response = await userService.createUser(newUser);

      if (response?.statusCode == 200 || response?.statusCode == 201) {
        await fetchTotalPages();
        await fetchUsers();
        clearFields();
        Get.back();
        showSuccessSnackBar(message: response?.message ?? '');
      } else {
        showErrorSnackBar(message: response?.message ?? '');
      }
    } catch (e) {
      AppLogger.logError("Create user error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

  Future<void> updateUser(String id, StandardUserRequest data) async {
    showLoader();
    try {
      final StandardUserRequest request = StandardUserRequest(
        userName: data.userName,
        email: data.email,
        phone: data.phone,
        userRole: data.userRole,
        status: data.status,
        branchId: data.branchId,
        departmentId: data.departmentId,
        companyId: data.companyId,
      );

      final UpdateUserResponse? updateUserResponse =
          await userService.updateUserById(id, request);

      if (updateUserResponse?.statusCode == 200) {
        await fetchUsers();
        Get.back();
        showSuccessSnackBar(message: updateUserResponse!.message);
      } else {
        if (updateUserResponse?.message == "Phone already taken") {
          showErrorSnackBar(message: "Phone Number already taken.");
        } else {
          showErrorSnackBar(
              message:
                  updateUserResponse?.message ?? AppString.defaultErrorMessage);
        }
      }
    } catch (e) {
      AppLogger.logError("Error updating user: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

  Future<void> deleteUser(String userId) async {
    showLoader();
    try {
      final response = await userService.deleteUser(userId);

      if (response != null) {
        await fetchUsers();
        Get.back();
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(
            message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete user error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

  Future<FetchOrganizationById?> fetchOrganizationById(String id) async {
    showLoader();
    try {
      final response = await organizationService.getOrganizationById(id);
      if (response != null &&
          response.data.result.organizationName.isNotEmpty) {
        AppLogger.log(
            "Organization fetched: ${response.data.result.organizationName}");
        return response;
      } else {
        showErrorSnackBar(
            message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error fetching organization by ID: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
    return null;
  }

  Future<void> populateFieldsForEdit(UserListModel user) async {
    nameController.text = user.userName;
    emailController.text = user.email;
    phoneController.text = user.phone;

    try {
      final String? orgId = SharedPreference.getUserOrganizationId();

      if (orgId == null || orgId.isEmpty) {
        AppLogger.logError("Admin's organization ID not found");
        showErrorSnackBar(message: "Admin organization not found");
        return;
      }

      final orgResponse = await fetchOrganizationById(orgId);

      if (orgResponse != null) {
        final org = orgResponse.data.result;
        selectedOrganization.value = org;
        fetchOrganizationList.value = [org];

        await fetchBranchByOrgId(org.id);
        final branch = branchList
            .firstWhereOrNull((b) => b.id == user.branch?.id.toString());
        selectedBranch.value = branch;

        if (branch != null) {
          await fetchDepartmentByBranchId(branch.id.toString());
          final dept = departmentList
              .firstWhereOrNull((d) => d.id == user.department?.id.toString());
          selectedDepartment.value = dept;
        }
      } else {
        AppLogger.logError("Org not found for admin during edit");
      }
    } catch (e) {
      AppLogger.logError("populateFieldsForEdit error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    selectedUserType.value = user.userRole;
    selectedStatus.value = user.status;
  }

  Future<void> initializeOrganization() async {
    showLoader();
    try {
      final userOrgId = await SharedPreference.getUserOrganizationId();

      if (userOrgId == null) {
        showErrorSnackBar(
            message: "Organization ID not found in Shared Preferences");
        return;
      }

      final orgResponse = await fetchOrganizationById(userOrgId);

      if (orgResponse != null) {
        final org = orgResponse.data.result;
        AppLogger.log("Fetched organization: ${org.organizationName}");
        selectedOrganization.value = org;
        //organizationList.value = [org];
        await fetchBranchByOrgId(org.id);
      }
    } catch (e) {
      AppLogger.logError("Initialization Error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> fetchUserById(String id) async {
    try {
      final user = await userService.getUserById(id);

      if (user != null) {
        selectedUser.value = user;
      } else {
        showErrorSnackBar(message: AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error fetching user by ID: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }
}

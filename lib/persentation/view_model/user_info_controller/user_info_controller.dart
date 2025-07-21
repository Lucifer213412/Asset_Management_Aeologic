import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/data/service/user_service.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart' as fetchOrg;
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart' as orgResp;
import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/user/update_user/update_user_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart';

// class UserController extends BaseController {
//   final dummyUserList = <DummyUserModel>[].obs;
//   final userList = <UserListModel>[].obs;
//   final createUserList = <CreateUserRequest?>[].obs;
//   final UserService userService = UserService();
//   final OrganizationService organizationService = OrganizationService();
//
//
//   // final isLoading = false.obs;
//
//   // Form Controllers
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   // Static Dropdown Data
//   // final organizations = <Organization>[
//   //   Organization(id: 1, name: 'Org A'),
//   //   Organization(id: 2, name: 'Org B'),
//   // ].obs;
//   //
//   // final branches = <Branch>[
//   //   Branch(id: 1, name: 'Branch A1', organizationId: 1),
//   //   Branch(id: 2, name: 'Branch A2', organizationId: 1),
//   //   Branch(id: 3, name: 'Branch B1', organizationId: 2),
//   // ].obs;
//   //
//   // final departments = <Department>[
//   //   Department(id: 1, name: 'Dept A1', branchId: 1),
//   //   Department(id: 2, name: 'Dept A2', branchId: 2),
//   //   Department(id: 3, name: 'Dept B1', branchId: 3),
//   // ].obs;
//
//
// //  final branches = <Branch>[].obs;
//   var organizationList = <OrganizationList>[].obs;
//   var branchList = <BranchByOrg>[].obs;
//   var departmentList = <DepartmentsByBranch>[].obs;
//   //final departments = <Department>[].obs;
//
//
//   final userTypes = ["Super Admin", "Admin", "User"];
//   final statusList = ["Active", "Inactive"];
//
//   // Selected Dropdowns
//   final selectedOrganization = Rxn<OrganizationList>();
//   final selectedBranch = Rxn<BranchByOrg>();
//   final selectedDepartment = Rxn<DepartmentsByBranch>();
//   final selectedUserType = RxnString();
//   final selectedStatus = RxnString();
//
//   final isPasswordHidden = true.obs;
//
//   var departmentListByBranchId = Rxn<DepartmentResponseByBranchID>();
//   var branchListByOrgId = Rxn<BranchResponseByOrgId>();
//   @override
//   void onInit() {
//     super.onInit();
//     fetchUsers();
//     getAllOrganizations();
//     fetchBranchByOrgId("681994769ab3e53a054425b5");
//     fetchDepartmentByBranchId("681d7e7788e471265c2ff676");
//   }
//
//
//   @override
//   void onClose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     passwordController.dispose();
//     super.onClose();
//   }
//
//   // Visibility Toggle
//   void togglePasswordVisibility() => isPasswordHidden.toggle();
//
//   // Fetch Dummy Data
//   Future<void> fetchUsers() async {
//     showLoader();
//     try {
//       // Fetch user list from the service
//       dummyUserList.value = await UserService.fetchUsers();
//       final List<UserListModel> users = await userService.getUserList();
//
//       // Update observable list
//       userList.value = users;
//
//       AppLogger.log("Fetched ${users.length} users successfully.");
//     } catch (e) {
//       AppLogger.logError("Error fetching users: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   // Form Utilities
//   void clearFields() {
//     nameController.clear();
//     emailController.clear();
//     phoneController.clear();
//     passwordController.clear();
//     selectedOrganization.value = null;
//     selectedBranch.value = null;
//     selectedDepartment.value = null;
//     selectedUserType.value = null;
//     selectedStatus.value = null;
//   }
//
//   // Handle Dropdown Changes
//   void onOrganizationSelected(OrganizationList? org) {
//     selectedOrganization.value = org;
//     selectedBranch.value = null;
//     selectedDepartment.value = null;
//
//   }
//
//   // void onOrganizationSelected(Organization? org) async {
//   //   selectedOrganization.value = org;
//   //   selectedBranch.value = null;
//   //   selectedDepartment.value = null;
//   //
//   //   if (org != null) {
//   //     await fetchBranchByOrgId(org.id.toString());
//   //     branches.value = branchListByOrgId.value?.data ?? [];
//   //   }
//   // }
//   Future<void> getAllOrganizations() async {
//     showLoader();
//     try {
//       // Fetch user list from the service
//       final OrganizationResponse organizationResponse = await organizationService.getOrganizationList();
//
//       // Update observable list
//       organizationList.value = organizationResponse.organizations;
//
//       AppLogger.log("Fetched ${organizationList.length} users successfully.");
//     } catch (e) {
//       AppLogger.logError("Error fetching users: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//
//   void onBranchSelected(BranchByOrg? branch) {
//     selectedBranch.value = branch;
//     selectedDepartment.value = null;
//   }
//
//   // void onBranchSelected(Branch? branch) async {
//   //   selectedBranch.value = branch;
//   //   selectedDepartment.value = null;
//   //
//   //   if (branch != null) {
//   //     await fetchDepartmentByBranchId(branch.id.toString());
//   //     departments.value = departmentListByBranchId.value?.data ?? [];
//   //   }
//   // }
//
//
//   // List<BranchByOrg> get filteredBranches =>
//   //     branches.where((b) => b.organizationId == selectedOrganization.value?.id).toList();
//   //
//   // List<Department> get filteredDepartments =>
//   //     departments.where((d) => d.branchId == selectedBranch.value?.id).toList();
//
//
//   //Dynamic
//   // List<Branch> get filteredBranches => branches;
//   // List<Department> get filteredDepartments => departments;
//   CreateUserRequest _createUser() {
//     return CreateUserRequest(
//       //  id: id ?? DateTime.now().millisecondsSinceEpoch,
//       userName: nameController.text.trim(),
//       email: emailController.text.trim(),
//       phone: phoneController.text.trim(),
//       // password: passwordController.text.trim(),
//       companyId: selectedOrganization.value!.id.toString(),
//       branchId: selectedBranch.value!.id.toString(),
//       departmentId: selectedDepartment.value!.id.toString(),
//       userRole: selectedUserType.value!,
//       status: selectedStatus.value!,
//     );
//   }
//
//
//   // CRUD Operations
//   Future<void> createUser() async {
//     if (!_validateForm(isEdit: false)) return;
//
//     showLoader();
//     try {
//       final CreateUserRequest newUser = _createUser();
//     final CreateUserResponse? createUserResponse =   await userService.createUser(newUser);
//      // createUserList.add(newUser);
//
//       if (createUserResponse != null ) {
//         clearFields();
//         hideLoader();
//         Get.back();
//         showSuccessSnackBar(message: AppString.userAddedSuccessfully);
//
//       } else {
//         clearFields();
//         hideLoader();
//         showErrorSnackBar(message: AppString.defaultErrorMessage);
//
//         // If null or missing token, assume error already shown in service
//         AppLogger.log("create User failed");
//       }
//     } catch (e) {
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//       AppLogger.logError("Unexpected create user error: $e");
//     } finally {
//       hideLoader();
//     }
//
//   }
//   bool _validateForm({required bool isEdit}) {
//     if (!GetUtils.isEmail(emailController.text.trim())) {
//       showErrorSnackBar(message: AppString.invalidEmail);
//       return false;
//     }
//
//     // if (!isEdit && passwordController.text.length < 6) {
//     //   showErrorSnackBar(message: AppString.enterValidPassword);
//     //   return false;
//     // }
//
//     if (selectedOrganization.value == null ||
//         selectedBranch.value == null ||
//         selectedDepartment.value == null ||
//         selectedUserType.value == null ||
//         selectedStatus.value == null) {
//       showErrorSnackBar(message: AppString.completeAllDetails);
//       return false;
//     }
//
//     return true;
//   }
//
//
//
//
//   Future<void> updateUser(DummyUserModel oldUser) async {
//     if (!_validateForm(isEdit: true)) return;
//
//     showLoader();
//     await Future.delayed(const Duration(milliseconds: 800));
//
//     final updatedUser = _createUserModel(id: oldUser.id);
//     final index = dummyUserList.indexWhere((u) => u.id == oldUser.id);
//     if (index != -1) {
//       dummyUserList[index] = updatedUser;
//     }
//
//     clearFields();
//     hideLoader();
//     Get.back();
//     showSuccessSnackBar(message: AppString.userEditSuccessfully);
//   }
//
//   Future<void> deleteUser(int id) async {
//     showLoader();
//     await Future.delayed(const Duration(milliseconds: 500));
//     dummyUserList.removeWhere((u) => u.id == id);
//     hideLoader();
//     showSuccessSnackBar(message: AppString.userDeletedSuccessfully);
//   }
//
//   //OrganizationByBranchId
//   // Future<void> fetchDepartmentByBranchId(String branchId) async {
//   //   showLoader();
//   //   try {
//   //     // final result = await appRepository.getDepartmentListByBranchID(branchId);
//   //     // if (result is DataSuccess) {
//   //     //   departmentListByBranchId.value = result.data;
//   //     //   AppLogger.log("Fetched ${departmentListByBranchId.length} departments for branch $branchId.");
//   //     // } else {
//   //     //   showErrorSnackBar(message: result.error.toString());
//   //     //   AppLogger.logError("Error: ${result.error}");
//   //     // }
//   //     final DepartmentResponseByBranchID departments = await userService.getDepartmentByBranchId(branchId);
//   //     departmentList.value = departments.data ?? [];
//   //
//   //     AppLogger.log("Fetched departments for branch $branchId.");
//   //   } catch (e) {
//   //     AppLogger.logError("Exception: $e");
//   //     showErrorSnackBar(message: AppString.defaultErrorMessage);
//   //   } finally {
//   //     hideLoader();
//   //   }
//   // }
//
//   Future<void> fetchDepartmentByBranchId(String branchId) async {
//     showLoader();
//     try {
//       final DepartmentResponseByBranchID response = await userService.getDepartmentByBranchId(branchId);
//
//       departmentList.value = response.data?.departments ?? [];
//
//       AppLogger.log("Fetched ${departmentList.length} departments for branch $branchId.");
//     } catch (e) {
//       AppLogger.logError("Exception: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//   //BranchByOrgId
// //   Future<void> fetchBranchByOrgId(String orgId) async {
// //     showLoader();
// //     try {
// //       final BranchResponseByOrgId branches = await userService.getBranchByOrgId(orgId);
// //       branchList.value = branches.data ?? [];
// //
// //       AppLogger.log("Fetched branches for org $orgId.");
// //     } catch (e) {
// //       AppLogger.logError("Exception: $e");
// //       showErrorSnackBar(message: AppString.defaultErrorMessage);
// //     } finally {
// //       hideLoader();
// //   }
// //
// //
// // }
//   Future<void> fetchBranchByOrgId(String orgId) async {
//     showLoader();
//     try {
//       final BranchResponseByOrgId branchesResponse = await userService.getBranchByOrgId(orgId);
//
//       if (branchesResponse.success == true && branchesResponse.data?.branches != null) {
//         branchList.value = branchesResponse.data!.branches!;
//         AppLogger.log("Fetched ${branchList.length} branches for org $orgId.");
//       } else {
//         AppLogger.log("No branches found for org $orgId.");
//         branchList.clear();
//       }
//     } catch (e) {
//       AppLogger.logError("Exception in fetchBranchByOrgId: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//       branchList.clear();
//     } finally {
//       hideLoader();
//     }
//   }
//
//   void populateFieldsForEdit(DummyUserModel user) {
//     nameController.text = user.userName;
//     emailController.text = user.email;
//     phoneController.text = user.phone;
//     passwordController.text = user.password;
//
//     selectedOrganization.value =
//         organizationList.firstWhereOrNull((org) => org.id == user.organizationId.toString());
//     onOrganizationSelected(selectedOrganization.value);
//
//     selectedBranch.value =
//         branchList.firstWhereOrNull((b) => b.id == user.branchId.toString());
//     onBranchSelected(selectedBranch.value);
//
//     selectedDepartment.value =
//         departmentList.firstWhereOrNull((d) => d.id == user.departmentId.toString());
//
//     selectedUserType.value = user.userType;
//     selectedStatus.value = user.status;
//   }
//
//   // Helpers
//
//   DummyUserModel _createUserModel({int? id}) {
//     return DummyUserModel(
//       id: id ?? DateTime.now().millisecondsSinceEpoch,
//       userName: nameController.text.trim(),
//       email: emailController.text.trim(),
//       phone: phoneController.text.trim(),
//       password: passwordController.text.trim(),
//       organizationId: 0,
//       branchId: 0,
//       departmentId:0,
//       userType: selectedUserType.value!,
//       status: selectedStatus.value!,
//     );
//   }
// }
class UserController extends BaseController {
  final userList = <UserListModel>[].obs;
  final selectedOrganization = Rxn<fetchOrg.OrganizationResult>();
  final organizationList = <orgResp.OrganizationResult>[].obs;
  final fetchOrganizationList = <fetchOrg.OrganizationResult>[].obs;
  final branchList = <BranchByOrg>[].obs;
  final departmentList = <DepartmentsByBranch>[].obs;

  final UserService userService = UserService();
  final OrganizationService organizationService = OrganizationService();

  // Form Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Dropdown Data
  final superAdminAssignedRole = ["ADMIN", "MANAGER","USER",];
  final userAdminAssignedRole = ["MANAGER","USER"];
  final statusList = ["ACTIVE", "IN_ACTIVE"];

  // Dropdown Selections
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
  int totalPages = 1;
  bool hasShownEndMessage = false;

  final RxBool isFormSubmitted = false.obs;

  @override
  void onInit() async {
    super.onInit();
    nameController.addListener(_validateUserName);
    emailController.addListener(_validateEmail);
    phoneController.addListener(_validatePhone);
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
        AppLogger.log("Pagination triggered");
        fetchUsers(isPagination: true);
      }
    });
    fetchUsers();
    await initializeOrganization();
    // fetchUsers();
    //getAllOrganizations();
  }

  void _validateUserName() {
    if (isNameDirty.value) {
      userNameError.value = Validators.validateName(nameController.text, "User Name", 3) ?? '';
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
  //   Future<void> fetchUsers() async {
  //   showLoader();
  //   try {
  //     // Fetch user list from the service
  //     dummyUserList.value = await UserService.fetchUsers();
  //     final List<UserListModel> users = await userService.getUserList();
  //
  //     // Update observable list
  //     userList.value = users;
  //
  //     AppLogger.log("Fetched ${users.length} users successfully.");
  //   } catch (e) {
  //     AppLogger.logError("Error fetching users: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

  // Fetch Users
  Future<void> fetchUsers({String search = '', bool isPagination = false}) async {
    if (isPagination) {
      if (isPaginationLoading.value || currentPage > totalPages) return;
      isPaginationLoading.value = true;
      update();
    } else {
      isLoading.value = true;
      currentPage = 1;
      userList.clear();
    }
    showLoader();

    try {
      final UserListResponse? users = await userService.getUserList(search: search,page: currentPage,limit: 10,
        createdFrom: createdFrom.value.isNotEmpty ? createdFrom.value : null,
        createdTo: createdTo.value.isNotEmpty ? createdTo.value : null,
        selectedDate: selectedDate.value.isNotEmpty ? selectedDate.value : null,
      );
       if (users?.status == 200) {
        totalPages = users?.data?.pagination?.totalPages ?? 1;
        AppLogger.log("Page: $currentPage / Total Pages: $totalPages");

        if (isPagination) {
          userList.addAll(users?.data?.users ?? []);
        } else {
          userList.assignAll(users?.data?.users ?? []);
        }

        currentPage++;
        if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
          hasShownEndMessage = true;
          // Future.delayed(const Duration(milliseconds: 500), () {
          //   showSuccessSnackBar(message: "No more users");
          // });
        }
       } else {
         //showErrorSnackBar(message: users?.message ?? '');
       }
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      isFirstFetchDone.value = true;
      update();
    }
  }
  // Future<void> fetchUsers() async {
  //   showLoader();
  //   try {
  //     final UserListResponse? users = await userService.getUserList();
  //     if (users?.data != null) {
  //       userList.value = users?.data?.users ?? [];
  //       AppLogger.log("Fetched ${users?.data?.users?.length} users.");
  //     } else {
  //       showErrorSnackBar(message: users?.message ?? '');
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error fetching users: $e");
  //     showErrorSnackBar(message: e.toString());
  //   } finally {
  //     hideLoader();
  //   }
  // }

  // Fetch Organizations
  Future<void> getAllOrganizations() async {
    showLoader();
    try {
      final response = await organizationService.getOrganizationList();
      //organizationList.value = (response.data as List<dynamic>).map((e) => OrganizationResult.fromJson(e)).toList();
      organizationList.value = response.data.organizations;
    } catch (e) {
      AppLogger.logError("Error fetching organizations: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  // Future<void> getAllOrganizations({String search = '',bool isPagination = false}) async {
  //   //showLoader();
  //   if (isPagination) {
  //     if (isPaginationLoading.value  || currentPage > totalPages) {
  //       return;
  //     }
  //   }
  //   if (isPagination) {
  //     isPaginationLoading.value = true;
  //     update(); // notify UI if needed
  //   } else {
  //     isLoading.value = true;
  //     currentPage = 1;
  //     organizationList.clear();
  //   }
  //   try {
  //     final response = await organizationService.getOrganizationList(search: search,page: currentPage, limit: 10);
  //     final data = response.data;
  //     //final newList = data.organizations;
  //     totalPages = data.pagination.totalPages;
  //     AppLogger.log("Page: $currentPage / Total Pages: $totalPages");
  //
  //     if (isPagination) {
  //       organizationList.addAll(data.organizations);
  //     } else {
  //       organizationList.assignAll(data.organizations);
  //     }
  //
  //     currentPage++;
  //     if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
  //       hasShownEndMessage = true;
  //       Future.delayed(const Duration(milliseconds: 500), () {
  //         showSuccessSnackBar(message: "No more organizations");
  //       });
  //     }
  //
  //
  //   } catch (e) {
  //     AppLogger.logError("Error fetching organizations: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     isLoading.value = false;
  //     isPaginationLoading.value = false;
  //     update();
  //   }
  //
  //   // if (currentPage > totalPages) {
  //   //   showErrorSnackBar(message: "No more organizations");
  //   // }
  // }

  // Organization Selected
  void onOrganizationSelected(fetchOrg.OrganizationResult? org) async {
    selectedOrganization.value = org;
    selectedBranch.value = null;
    selectedDepartment.value = null;
    branchList.clear();
    departmentList.clear();

    if (org != null) {
      await fetchBranchByOrgId(org.id.toString());
    }
  }

  // Branch Selected
  void onBranchSelected(BranchByOrg? branch) async {
    selectedBranch.value = branch;
    selectedDepartment.value = null;
    departmentList.clear();

    if (branch != null) {
      await fetchDepartmentByBranchId(branch.id.toString());
    }
  }

  // Fetch Branches by Org ID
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

  // Fetch Departments by Branch ID
  Future<void> fetchDepartmentByBranchId(
      String branchId, {
        String search = '',
        bool isPagination = false,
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
        hasShownEndMessage = true;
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
  // Future<void> fetchDepartmentByBranchId(String branchId) async {
  //   showLoader();
  //   try {
  //     final response = await userService.getDepartmentByBranchId(branchId);
  //     departmentList.value = response.data?.departments ?? [];
  //   } catch (e) {
  //     AppLogger.logError("Error fetching departments: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

  // Toggle Password Visibility
  void togglePasswordVisibility() => isPasswordHidden.toggle();

  // Clear Form Fields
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

  // void clearFields() {
  //   nameController.clear();
  //   emailController.clear();
  //   phoneController.clear();
  //   passwordController.clear();
  //   selectedOrganization.value = null;
  //   selectedBranch.value = null;
  //   selectedDepartment.value = null;
  //   selectedUserType.value = null;
  //   selectedStatus.value = null;
  //   branchList.clear();
  //   departmentList.clear();
  // }

  // Create User Model for Submission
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

  // Form Validation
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

  // Create User
  Future<void> createUser() async {
    if (!_validateForm(isEdit: false)) return;

    showLoader();
    try {
      final newUser = _createUser();
      final response = await userService.createUser(newUser);

      if (response?.statusCode == 200 || response?.statusCode == 201) {
        await fetchUsers(); // Refresh list
        clearFields();
        Get.back();
        showSuccessSnackBar(message:response?.message ?? '');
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

  // Update User (only dummy model handled here)
  // Future<void> updateUser(UserListModel oldUser) async {
  //   if (!_validateForm(isEdit: true)) return;
  //
  //   showLoader();
  //   await Future.delayed(const Duration(milliseconds: 800));
  //   // Dummy logic for now; you can update with real backend
  //   clearFields();
  //   Get.back();
  //   showSuccessSnackBar(message: AppString.userEditSuccessfully);
  //   hideLoader();
  // }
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

      final UpdateUserResponse? updateUserResponse = await userService.updateUserById(id, request);

      if (updateUserResponse?.statusCode == 200) {
        await fetchUsers(); // or your refresh logic
        Get.back();
        showSuccessSnackBar(message: updateUserResponse!.message);
      } else {
        showErrorSnackBar(message: updateUserResponse?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error updating user: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }


  // Delete User (dummy only)
  // Future<void> deleteUser(int id) async {
  //   showLoader();
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   hideLoader();
  //   showSuccessSnackBar(message: AppString.userDeletedSuccessfully);
  // }

  Future<void> deleteUser(String userId) async {
    showLoader();
    try {
      final response = await userService.deleteUser(userId);

      if (response != null ) {
        await fetchUsers(); // Refresh list after deletion
        Get.back(); // Navigate back or close dialog
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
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
      if (response != null && response.data.result.organizationName.isNotEmpty) {
        AppLogger.log("Organization fetched: ${response.data.result.organizationName}");
        return response;
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error fetching organization by ID: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
    return null;
  }


  // Populate Fields When Editing
  // Future<void> populateFieldsForEdit(UserListModel user) async {
  //   nameController.text = user.userName;
  //   emailController.text = user.email;
  //   phoneController.text = user.phone;
  // //  passwordController.text = user.password;
  //
  //
  //   final org = fetchOrganizationList.firstWhereOrNull((o) => o.id == user.company?.id);
  //   selectedOrganization.value = org;
  //   // final org = organizationList.firstWhereOrNull(
  //   //         (o) => o.id == user.company?.id.toString());
  //   // selectedOrganization.value = org;
  //
  //   if (org != null) {
  //     await fetchBranchByOrgId(org.id.toString());
  //     final branch = branchList.firstWhereOrNull(
  //             (b) => b.id == user.branch?.id.toString());
  //     selectedBranch.value = branch;
  //
  //     if (branch != null) {
  //       await fetchDepartmentByBranchId(branch.id.toString());
  //       final dept = departmentList.firstWhereOrNull(
  //               (d) => d.id == user.department?.id.toString());
  //       selectedDepartment.value = dept;
  //     }
  //   }
  //
  //   selectedUserType.value = user.userRole;
  //   selectedStatus.value = user.status;
  // }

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

        // Fetch branches for admin's org
        await fetchBranchByOrgId(org.id);
        final branch = branchList.firstWhereOrNull((b) => b.id == user.branch?.id.toString());
        selectedBranch.value = branch;

        if (branch != null) {
          // Fetch departments under selected branch
          await fetchDepartmentByBranchId(branch.id.toString());
          final dept = departmentList.firstWhereOrNull((d) => d.id == user.department?.id.toString());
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


  // Future<void> initializeOrganization() async {
  //   try {
  //     final String? orgId = SharedPreference.getUserOrganizationId();
  //     if (orgId == null || orgId.isEmpty) {
  //       AppLogger.logError("Organization ID not found in shared preferences.");
  //       return;
  //     }
  //
  //     // Fetch organization by ID
  //     final response = await organizationService.getOrganizationById(orgId);
  //     if (response?.data != null) {
  //       final org = response?.data!;
  //       selectedOrganization.value = org;
  //       fetchOrganizationList.value = [org]; // In case dropdown is used
  //
  //       // Fetch branches
  //       await fetchBranchByOrgId(org.id!);
  //       if (branchList.isNotEmpty) {
  //         selectedBranch.value = branchList.first;
  //
  //         // Fetch departments
  //         await fetchDepartmentByBranchId(selectedBranch.value!.id!);
  //         if (departmentList.isNotEmpty) {
  //           selectedDepartment.value = departmentList.first;
  //         }
  //       }
  //     } else {
  //       AppLogger.logError("Organization not found for ID: $orgId");
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error initializing organization: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   }
  // }


  Future<void> initializeOrganization() async {
    showLoader();
    try {
      final userOrgId = await SharedPreference.getUserOrganizationId();

      if (userOrgId == null) {
        showErrorSnackBar(message: "Organization ID not found in Shared Preferences");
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
    showLoader();
    try {
      final user = await userService.getUserById(id);

      if (user != null) {
        // Use the fetched user object as needed
        // Example: update Rx variable or controller state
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

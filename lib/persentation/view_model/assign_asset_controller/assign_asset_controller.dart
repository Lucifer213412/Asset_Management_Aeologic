// // import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_request_model.dart';
// // import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/assign_asset_response_model.dart';
// // import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_request_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:assest_managment/core/constants/string_constant.dart';
// // import 'package:assest_managment/core/utils/app_logger.dart';
// // import 'package:assest_managment/core/utils/shared_prefs.dart';
// // import 'package:assest_managment/data/service/assign_asset_service.dart';
// // import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// // import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
// //
// // class AssignAssetController extends BaseController {
// //   final AssignAssetService assignAssetService = AssignAssetService();
// //
// //   final assignAssetList = <Assignment>[].obs;
// //   final RxBool isLoading = false.obs;
// //
// //   final RxString selectedAssetId = ''.obs;
// //   final RxString selectedUserId = ''.obs;
// //   final RxString selectedDepartmentId = ''.obs;
// //
// //   final TextEditingController searchController = TextEditingController();
// //   final ScrollController scrollController = ScrollController();
// //
// //   int currentPage = 1;
// //   int totalPages = 1;
// //   bool hasShownEndMessage = false;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     scrollController.addListener(() {
// //       if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
// //         getAssignAssetList(isPagination: true);
// //       }
// //     });
// //     getAssignAssetList();
// //   }
// //
// //
// //   Future<void> getAssignAssetList({bool isPagination = false}) async {
// //     if (isPagination && (currentPage > totalPages || isLoading.value)) return;
// //     isLoading.value = true;
// //
// //     try {
// //       final parsed = await assignAssetService.getAllAssignAssets(); // already returns AssetAssignmentsResponse
// //
// //       if (parsed != null && parsed.data != null) {
// //         totalPages = parsed.data!.pagination?.totalPages ?? 1;
// //
// //         if (isPagination) {
// //           assignAssetList.addAll(parsed.data!.assignments ?? []);
// //         } else {
// //           assignAssetList.assignAll(parsed.data!.assignments ?? []);
// //         }
// //
// //         currentPage++;
// //
// //         if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
// //           hasShownEndMessage = true;
// //           Future.delayed(const Duration(milliseconds: 500), () {
// //             showSuccessSnackBar(message: "No more assignments");
// //           });
// //         }
// //       }
// //     } catch (e) {
// //       AppLogger.logError("Error fetching assigned assets: $e");
// //       showErrorSnackBar(message: AppString.defaultErrorMessage);
// //     } finally {
// //       isLoading.value = false;
// //       update();
// //     }
// //   }
// //
// //
// //
// //   Future<void> createAssignAsset() async {
// //     if (selectedAssetId.isEmpty || selectedUserId.isEmpty || selectedDepartmentId.isEmpty) {
// //       showErrorSnackBar(message: AppString.completeAllDetails);
// //       return;
// //     }
// //
// //     showLoader();
// //     try {
// //       final request = AssignAssetRequest(
// //         assetId: selectedAssetId.value,
// //         userId: selectedUserId.value,
// //         departmentId: selectedDepartmentId.value,
// //       );
// //       final response = await assignAssetService.createAssignAsset(request);
// //       if (response?.success == true) {
// //         await getAssignAssetList();
// //         clearFormFields();
// //         Get.back();
// //         showSuccessSnackBar(message: response?.message ?? '');
// //       } else {
// //         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
// //       }
// //     } catch (e) {
// //       AppLogger.logError("Create assign asset error: $e");
// //       showErrorSnackBar(message: AppString.defaultErrorMessage);
// //     } finally {
// //       hideLoader();
// //     }
// //   }
// //
// //   Future<void> updateAssignAsset(String id) async {
// //     showLoader();
// //     try {
// //       final request = UpdateAssignAssetRequest(
// //         assetId: selectedAssetId.value,
// //         userId: selectedUserId.value,
// //         departmentId: selectedDepartmentId.value,
// //       );
// //       final response = await assignAssetService.updateAssignAssetById(id, request);
// //       if (response?.success == true) {
// //         await getAssignAssetList();
// //         Get.back();
// //         showSuccessSnackBar(message: response?.message ?? '');
// //       } else {
// //         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
// //       }
// //     } catch (e) {
// //       AppLogger.logError("Update assign asset error: $e");
// //       showErrorSnackBar(message: AppString.defaultErrorMessage);
// //     } finally {
// //       hideLoader();
// //     }
// //   }
// //
// //   Future<void> deleteAssignAsset(String id) async {
// //     showLoader();
// //     try {
// //       final response = await assignAssetService.deleteAssignAssetById(id);
// //       if (response?.success == true) {
// //         await getAssignAssetList();
// //         Get.back();
// //         showSuccessSnackBar(message: response?.message ?? '');
// //       } else {
// //         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
// //       }
// //     } catch (e) {
// //       AppLogger.logError("Delete assign asset error: $e");
// //       showErrorSnackBar(message: AppString.defaultErrorMessage);
// //     } finally {
// //       hideLoader();
// //     }
// //   }
// //
// //   void populateFieldsForEdit(Assignment assignment) {
// //     selectedAssetId.value = assignment.asset?.id ?? '';
// //     selectedUserId.value = assignment.user?.id ?? '';
// //     selectedDepartmentId.value = assignment.asset?.department?.id ?? '';
// //   }
// //
// //   void clearFormFields() {
// //     selectedAssetId.value = '';
// //     selectedUserId.value = '';
// //     selectedDepartmentId.value = '';
// //   }
// //
// //   @override
// //   void onClose() {
// //     searchController.dispose();
// //     scrollController.dispose();
// //     super.onClose();
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/app_logger.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/data/service/assign_asset_service.dart';
// import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_request_model.dart';
// import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/assign_asset_response_model.dart';
// import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_request_model.dart';
// import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
// import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
// import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
//
// import '../../../domain/model/branch/getBranch/branch_by_id_model.dart';
//
// class AssignAssetController extends BaseController {
//   final AssignAssetService assignAssetService = AssignAssetService();
//
//   final assignAssetList = <Assignment>[].obs;
//   final assetList = <AssetListData>[].obs;
//   final userList = <UserListModel>[].obs;
//   final branchList = <BranchData>[].obs;
//
//   final isLoading = false.obs;
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//
//   final Rxn<AssetListData> selectedAsset = Rxn<AssetListData>();
//   final Rxn<UserListModel> selectedUser = Rxn<UserListModel>();
//   final Rxn<BranchData> selectedBranch = Rxn<BranchData>();
//
//   final RxString selectedAssetId = ''.obs;
//   final RxString selectedUserId = ''.obs;
//   final RxString selectedBranchId = ''.obs;
//   final RxString selectedDepartmentId = ''.obs;
//
//   final TextEditingController searchController = TextEditingController();
//   final TextEditingController departmentIdController = TextEditingController();
//
//   final ScrollController scrollController = ScrollController();
//
//   int currentPage = 1;
//   int totalPages = 1;
//   bool hasShownEndMessage = false;
//
//   @override
//   void onInit() {
//     super.onInit();
//     scrollController.addListener(() {
//       if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
//         getAssignAssetList(isPagination: true);
//       }
//     });
//     fetchAllAssets();
//     fetchAllUsers();
//     getAssignAssetList();
//   }
//
//   void clearForm() {
//     selectedAsset.value = null;
//     selectedUser.value = null;
//     selectedBranch.value = null;
//     departmentIdController.clear();
//   }
//
//   Future<void> fetchAllAssets() async {
//     try {
//       isLoading.value = true;
//       final response = await assignAssetService.appRepository.getAssetList();
//       if (response != null && response.data != null) {
//         assetList.assignAll(response.data!.data?.assets ?? []);
//       }
//     } catch (e) {
//       AppLogger.logError("Error fetching assets: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   Future<void> fetchAllUsers() async {
//     try {
//       isLoading.value = true;
//       final response = await assignAssetService.appRepository.getAllUsers();
//       if (response != null && response.data != null) {
//         userList.assignAll(response.data!.data?.users ?? []);
//       }
//     } catch (e) {
//       AppLogger.logError("Error fetching users: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void loadAssignmentForEdit(Assignment assignment) {
//     selectedAssetId.value = assignment.asset?.id ?? '';
//     selectedUserId.value = assignment.user?.id ?? '';
//     selectedBranchId.value = assignment.user?.branch?.id ?? '';
//     selectedDepartmentId.value = assignment.asset?.department?.id ?? '';
//
//     selectedAsset.value = assetList.firstWhereOrNull((asset) => asset.id == selectedAssetId.value);
//     selectedUser.value = userList.firstWhereOrNull((user) => user.id == selectedUserId.value);
//     selectedBranch.value = branchList.firstWhereOrNull((branch) => branch.branch?.id == selectedBranchId.value);
//     departmentIdController.text = selectedDepartmentId.value;
//   }
//
//   void onUserSelected(UserListModel? user) {
//     selectedUser.value = user;
//     selectedUserId.value = user?.id ?? '';
//   }
//
//   void onBranchSelected(BranchData? branch) {
//     selectedBranch.value = branch;
//     selectedBranchId.value = branch?.branch?.id ?? '';
//   }
//
//   void onAssetSelected(AssetListData? asset) {
//     selectedAsset.value = asset;
//     selectedAssetId.value = asset?.id ?? '';
//     selectedDepartmentId.value = asset?.department?.id ?? '';
//     departmentIdController.text = selectedDepartmentId.value;
//   }
//
//   Future<void> getAssignAssetList({bool isPagination = false}) async {
//     if (isPagination && (currentPage > totalPages || isLoading.value)) return;
//     isLoading.value = true;
//
//     try {
//       final parsed = await assignAssetService.getAllAssignAssets();
//       if (parsed != null && parsed.data != null) {
//         totalPages = parsed.data!.pagination?.totalPages ?? 1;
//         if (isPagination) {
//           assignAssetList.addAll(parsed.data!.assignments ?? []);
//         } else {
//           assignAssetList.assignAll(parsed.data!.assignments ?? []);
//         }
//         currentPage++;
//         if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
//           hasShownEndMessage = true;
//           Future.delayed(const Duration(milliseconds: 500), () {
//             showSuccessSnackBar(message: "No more assignments");
//           });
//         }
//       }
//     } catch (e) {
//       AppLogger.logError("Error fetching assigned assets: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       isLoading.value = false;
//       update();
//     }
//   }
//
//
//   Future<void> createAssignAsset() async {
//     if (selectedAssetId.isEmpty || selectedUserId.isEmpty || selectedBranchId.isEmpty ||selectedDepartmentId.isEmpty) {
//       showErrorSnackBar(message: AppString.completeAllDetails);
//       return;
//     }
//
//     showLoader();
//     try {
//       // Fetch companyId and branchId from SharedPreferences
//       final companyId = await SharedPreference.getUserCompanyId();
//       final branchId = await SharedPreference.getUserBranchId();
//
//       final request = AssignAssetRequest(
//         assetId: selectedAssetId.value,
//         userId: selectedUserId.value,
//         departmentId: selectedDepartmentId.value,
//         companyId: companyId,
//         branchId: selectedBranchId.value,
//       );
//
//       final response = await assignAssetService.createAssignAsset(request);
//       if (response?.success == true) {
//         await getAssignAssetList();
//         clearForm();
//         Get.back();
//         showSuccessSnackBar(message: response?.message ?? '');
//       } else {
//         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Create assign asset error: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//   // Future<void> createAssignAsset() async {
//   //   if (selectedAssetId.isEmpty || selectedUserId.isEmpty || selectedDepartmentId.isEmpty) {
//   //     showErrorSnackBar(message: AppString.completeAllDetails);
//   //     return;
//   //   }
//   //
//   //   showLoader();
//   //   try {
//   //     final request = AssignAssetRequest(
//   //       assetId: selectedAssetId.value,
//   //       userId: selectedUserId.value,
//   //       departmentId: selectedDepartmentId.value,
//   //     );
//   //     final response = await assignAssetService.createAssignAsset(request);
//   //     if (response?.success == true) {
//   //       await getAssignAssetList();
//   //       clearForm();
//   //       Get.back();
//   //       showSuccessSnackBar(message: response?.message ?? '');
//   //     } else {
//   //       showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//   //     }
//   //   } catch (e) {
//   //     AppLogger.logError("Create assign asset error: $e");
//   //     showErrorSnackBar(message: AppString.defaultErrorMessage);
//   //   } finally {
//   //     hideLoader();
//   //   }
//   // }
//
//   Future<void> updateAssignAsset(String id) async {
//     showLoader();
//     try {
//       final request = UpdateAssignAssetRequest(
//         assetId: selectedAssetId.value,
//         userId: selectedUserId.value,
//         departmentId: selectedDepartmentId.value,
//       );
//       final response = await assignAssetService.updateAssignAssetById(id, request);
//       if (response?.success == true) {
//         await getAssignAssetList();
//         Get.back();
//         showSuccessSnackBar(message: response?.message ?? '');
//       } else {
//         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Update assign asset error: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   Future<void> deleteAssignAsset(String id) async {
//     showLoader();
//     try {
//       final response = await assignAssetService.deleteAssignAssetById(id);
//       if (response?.success == true) {
//         await getAssignAssetList();
//         Get.back();
//         showSuccessSnackBar(message: response?.message ?? '');
//       } else {
//         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Delete assign asset error: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   @override
//   void onClose() {
//     searchController.dispose();
//     scrollController.dispose();
//     departmentIdController.dispose();
//     super.onClose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/data/service/assign_asset_service.dart';
import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_request_model.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/assign_asset_response_model.dart';
import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_id_model.dart' as branchById;
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/get_asset_by_department_id_model.dart' as deptAsset;
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/get_users_by_department_id_model.dart' as deptUser;


class AssignAssetController extends BaseController {
  final AssignAssetService assignAssetService = AssignAssetService();

  final assignAssetList = <Assignment>[].obs;
  final assignAssetListFiltered = <deptAsset.Asset>[].obs;
  final userListFiltered = <deptUser.User>[].obs;
  final assetList = <AssetListData>[].obs;
  final userList = <UserListModel>[].obs;
  final branchList = <branchById.BranchData>[].obs;
  final branchListFiltered = <branchById.BranchDetails>[].obs;
  final departmentList = <DepartmentData>[].obs;

  final isLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final Rxn<AssetListData> selectedAsset = Rxn<AssetListData>();
  final Rxn<UserListModel> selectedUser = Rxn<UserListModel>();
  final Rxn<branchById.BranchData> selectedBranch = Rxn<branchById.BranchData>();
  final Rxn<DepartmentData> selectedDepartment = Rxn<DepartmentData>();
  final Rxn<branchById.BranchDetails> selectedBranchDetails = Rxn<branchById.BranchDetails>();

  final RxString selectedAssetId = ''.obs;
  final RxString selectedUserId = ''.obs;
  final RxString selectedBranchId = ''.obs;
  final RxString selectedDepartmentId = ''.obs;

  final RxString createdFrom = ''.obs;
  final RxString createdTo = ''.obs;
  final RxString selectedDate = ''.obs;


  bool get isCreatedDateRangeValid {
    return (createdFrom.isEmpty && createdTo.isEmpty) ||
        (createdFrom.isNotEmpty && createdTo.isNotEmpty);
  }



  final TextEditingController searchController = TextEditingController();
  final TextEditingController departmentIdController = TextEditingController();
  final TextEditingController assignAssetSearchController = TextEditingController();


  final ScrollController scrollController = ScrollController();

  int currentPage = 1;
  int totalPages = 1;
  bool hasShownEndMessage = false;
  final RxBool isFirstFetchDone = false.obs;
  final RxBool isPaginationLoading = false.obs;


  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
        getAssignAssetList(isPagination: true);
      }
    });
    fetchUserBranches();
    getAssignAssetList();
  }

  void clearForm() {
    selectedAsset.value = null;
    selectedUser.value = null;
    selectedBranch.value = null;
    selectedDepartment.value = null;
    departmentIdController.clear();
  }


  Future<void> fetchUserBranches() async {
    try {
      isLoading.value = true;

      final orgId = SharedPreference.getOrganizationId();

      if (orgId == null || orgId.isEmpty) {
        AppLogger.logError("Organization ID is missing in SharedPreferences.");
        showErrorSnackBar(message: "Organization ID not found.");
        return;
      }

      final response = await assignAssetService.appRepository.getBranchListByOrgID(orgId);
      final branchByOrgList = response.data?.data?.branches;

      if (branchByOrgList != null) {
        branchListFiltered.assignAll(
            branchByOrgList.map((b) => branchById.BranchDetails(
              id: b.id,
              branchName: b.branchName,
              state: b.state,
              city: b.city,
              createdAt: b.createdAt,
              updatedAt: b.updatedAt,
              company: branchById.Company(
                id: b.company?.id,
                organizationName: b.company?.organizationName,
              ),
              departments: [], // Convert if needed
              users: [],
              assets: [],
            ))
        );
      } else {
        branchListFiltered.clear();
      }
    } catch (e) {
      AppLogger.logError("Error fetching branches: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
    }
  }


  // Future<void> fetchUserBranches() async {
  //   try {
  //     isLoading.value = true;
  //     final response = await assignAssetService.getBranchesList();
  //     if (response != null && response.data != null) {
  //       final branch = response.data!.branches;
  //       if (branch != null) {
  //         branchListFiltered.assignAll([branch]);
  //       } else {
  //         branchListFiltered.clear();
  //       }
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error fetching branches: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }


  // Future<void> fetchUserBranches() async {
  //   try {
  //     isLoading.value = true;
  //     final response = await assignAssetService.appRepository.getBranchList();
  //     if (response != null && response.data != null) {
  //       branchListFiltered.assignAll(response.data!.data.branches ?? []);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error fetching branches: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> fetchDepartmentsByBranch(String branchId) async {
    try {
      isLoading.value = true;
      final response = await assignAssetService.appRepository.getDepartmentList();
      if (response != null && response.data != null) {
        departmentList.assignAll(response.data!.data?.departments ?? []);
      }
    } catch (e) {
      AppLogger.logError("Error fetching departments: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAssetsByDepartment(String departmentId) async {
    try {
      isLoading.value = true;
      final response = await assignAssetService.appRepository.getAssetList();
      if (response != null && response.data != null) {
        assetList.assignAll(response.data!.data?.assets ?? []);
      }
    } catch (e) {
      AppLogger.logError("Error fetching assets: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUsersByDepartment(String departmentId) async {
    try {
      isLoading.value = true;
      final response = await assignAssetService.appRepository.getUserList();
      if (response != null && response.data != null) {
        userList.assignAll(response.data!.data?.users ?? []);
      }
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void onBranchSelected(branchById.BranchData? branch) async {
    selectedBranch.value = branch;
    selectedBranchId.value = branch?.branch?.id ?? '';
    await fetchDepartmentsByBranch(selectedBranchId.value);
    selectedDepartment.value = null;
    selectedAsset.value = null;
    selectedUser.value = null;
    assetList.clear();
    userList.clear();
    departmentIdController.clear();
  }

  void onDepartmentSelected(DepartmentData? department) async {
    selectedDepartment.value = department;
    selectedDepartmentId.value = department?.id ?? '';
    departmentIdController.text = department?.departmentName ?? '';
    await fetchAssetsByDepartment(selectedDepartmentId.value);
    await fetchUsersByDepartment(selectedDepartmentId.value);
    selectedAsset.value = null;
    selectedUser.value = null;
  }

  void onAssetSelected(AssetListData? asset) {
    selectedAsset.value = asset;
    selectedAssetId.value = asset?.id ?? '';
  }

  void onUserSelected(UserListModel? user) {
    selectedUser.value = user;
    selectedUserId.value = user?.id ?? '';
  }

  Future<void> getAssignAssetList({
    bool isPagination = false,
    String? search,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async {
    if (isPagination && (currentPage > totalPages || isLoading.value)) return;
    isLoading.value = true;

    try {
      final parsed = await assignAssetService.getAllAssignAssets(
        search: search,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
      );

      if (parsed != null && parsed.data != null) {
        totalPages = parsed.data!.pagination?.totalPages ?? 1;

        if (isPagination) {
          assignAssetList.addAll(parsed.data!.assignments ?? []);
        } else {
          assignAssetList.assignAll(parsed.data!.assignments ?? []);
        }

        currentPage++;

        if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
          hasShownEndMessage = true;
          // Future.delayed(const Duration(milliseconds: 500), () {
          //   showSuccessSnackBar(message: "No more assignments");
          // });
        }
      }
    } catch (e) {
      AppLogger.logError("Error fetching assigned assets: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isFirstFetchDone.value = true;
      update();
    }
  }


  // Future<void> getAssignAssetList({bool isPagination = false}) async {
  //   if (isPagination && (currentPage > totalPages || isLoading.value)) return;
  //   isLoading.value = true;
  //   try {
  //     final parsed = await assignAssetService.getAllAssignAssets();
  //     if (parsed != null && parsed.data != null) {
  //       totalPages = parsed.data!.pagination?.totalPages ?? 1;
  //       if (isPagination) {
  //         assignAssetList.addAll(parsed.data!.assignments ?? []);
  //       } else {
  //         assignAssetList.assignAll(parsed.data!.assignments ?? []);
  //       }
  //       currentPage++;
  //       if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
  //         hasShownEndMessage = true;
  //         Future.delayed(const Duration(milliseconds: 500), () {
  //           showSuccessSnackBar(message: "No more assignments");
  //         });
  //       }
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error fetching assigned assets: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     isLoading.value = false;
  //     update();
  //   }
  // }

  Future<void> createAssignAsset() async {
    if (selectedAssetId.isEmpty || selectedUserId.isEmpty || selectedBranchId.isEmpty || selectedDepartmentId.isEmpty) {
      showErrorSnackBar(message: AppString.completeAllDetails);
      return;
    }

    showLoader();
    try {
      final companyId = await SharedPreference.getUserOrganizationId();
      AppLogger.log("CompanyID : ${companyId}");

      final request = AssignAssetRequest(
        assetId: selectedAssetId.value,
        userId: selectedUserId.value,
        departmentId: selectedDepartmentId.value,
        companyId: companyId,
        branchId: selectedBranchId.value,
      );

      final response = await assignAssetService.createAssignAsset(request);
      if (response?.success == true) {
        await getAssignAssetList();
        clearForm();
        Get.back();
        showSuccessSnackBar(message: response?.message ?? '');
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Create assign asset error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> updateAssignAsset(String id) async {
    showLoader();
    try {
      final request = UpdateAssignAssetRequest(
        assetId: selectedAssetId.value,
        userId: selectedUserId.value,
        departmentId: selectedDepartmentId.value,
      );
      final response = await assignAssetService.updateAssignAssetById(id, request);
      if (response?.success == true) {
        await getAssignAssetList();
        Get.back();
        showSuccessSnackBar(message: response?.message ?? '');
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Update assign asset error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> deleteAssignAsset(String id) async {
    showLoader();
    try {
      final response = await assignAssetService.deleteAssignAssetById(id);
      if (response?.success == true) {
        await getAssignAssetList();
        Get.back();
        showSuccessSnackBar(message: response?.message ?? '');
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete assign asset error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> getAssetsByDepartmentId(
      String departmentId, {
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
      assignAssetListFiltered.clear();
      hasShownEndMessage = false;
    }

    try {
      final response = await assignAssetService.getAssetsByDepartmentId(
        departmentId,
        search: search,
        page: currentPage,
        limit: 10,
      );

      if (response?.success == true) {
        totalPages = response?.data?.pagination?.totalPages ?? 1;

        final assets = response?.data?.assets ?? [];

        if (isPagination) {
          assignAssetListFiltered.addAll(assets);
        } else {
          assignAssetListFiltered.assignAll(assets);
        }

        currentPage++;

        if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
          hasShownEndMessage = true;
          // Optional:
          // showSuccessSnackBar(message: "No more assets in this department.");
        }

        AppLogger.log("Assets loaded for departmentId: $departmentId");
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("getAssetsByDepartmentId error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }


  // Future<void> getAssetsByDepartmentId(String departmentId) async {
  //   showLoader();
  //   try {
  //     final response = await assignAssetService.getAssetsByDepartmentId(departmentId);
  //     if (response?.success == true) {
  //       assignAssetListFiltered.value = response?.data?.assets ?? [];
  //       AppLogger.log("Assets loaded for departmentId: $departmentId");
  //     } else {
  //       showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("getAssetsByDepartmentId error: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

  Future<void> getUsersByDepartmentId(
      String departmentId, {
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
      userListFiltered.clear();
      hasShownEndMessage = false;
    }

    try {
      final response = await assignAssetService.getUsersByDepartmentId(
        departmentId,
        search: search,
        page: currentPage,
        limit: 10,
      );

      if (response?.success == true) {
        totalPages = response?.data?.pagination?.totalPages ?? 1;

        final users = response?.data?.users ?? [];

        if (isPagination) {
          userListFiltered.addAll(users);
        } else {
          userListFiltered.assignAll(users);
        }

        currentPage++;

        if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
          hasShownEndMessage = true;
          // Optional: showSuccessSnackBar(message: "No more users in this department.");
        }

        AppLogger.log("Users loaded for departmentId: $departmentId");
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("getUsersByDepartmentId error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }


  // Future<void> getUsersByDepartmentId(String departmentId) async {
  //   try {
  //     isLoading.value = true;
  //     final response = await assignAssetService.getUsersByDepartmentId(departmentId);
  //     if (response?.success == true) {
  //       userListFiltered.value = response?.data?.users ?? [];
  //       AppLogger.log("Users loaded for departmentId: $departmentId");
  //     } else {
  //       showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("fetchUsersByDepartment error: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  void resetFilterDates() {
    createdFrom.value = '';
    createdTo.value = '';
    selectedDate.value = '';
  }





  @override
  void onClose() {
    searchController.dispose();
    assignAssetSearchController.dispose();
    scrollController.dispose();
    departmentIdController.dispose();
    super.onClose();
  }


  void loadAssignmentForEdit(Assignment assignment) {
    // Set selected asset, user, branch, and department IDs
    selectedAssetId.value = assignment.asset?.id ?? '';
    selectedUserId.value = assignment.user?.id ?? '';
    selectedBranchId.value = assignment.user?.branch?.id ?? '';
    selectedDepartmentId.value = assignment.asset?.department?.id ?? '';

    // Set the selected branch
    selectedBranch.value = branchList.firstWhereOrNull(
          (b) => b.branch?.id == selectedBranchId.value,
    );

    // Set the department text field
    departmentIdController.text = selectedDepartmentId.value;

    //Load department-related data
    if (selectedBranchId.isNotEmpty) {
      fetchDepartmentsByBranch(selectedBranchId.value).then((_) {
        // After departments are fetched, fetch assets and users by department
        if (selectedDepartmentId.isNotEmpty) {
          getAssetsByDepartmentId(selectedDepartmentId.value);
          getUsersByDepartmentId(selectedDepartmentId.value);
        }

        // Set selected asset and user after lists are populated
        selectedAsset.value = assetList.firstWhereOrNull((a) => a.id == selectedAssetId.value);
        selectedUser.value = userList.firstWhereOrNull((u) => u.id == selectedUserId.value);
      });
    }
  }

}


// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/app_logger.dart';
// import 'package:assest_managment/data/service/assest_service.dart';
// import 'package:assest_managment/data/service/organization_service.dart';
// import 'package:assest_managment/data/service/user_service.dart';
// import 'package:assest_managment/domain/model/asset/standard_asset_request/standard_asset_request_model.dart';
// import 'package:assest_managment/domain/model/asset/delete_asset/delete_asset_by_id_request_model.dart';
// import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart' as asset;
// import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
// import 'package:assest_managment/domain/model/asset/update_asset/update_asset_response_model.dart';
// import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
// import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
// import 'package:assest_managment/domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart';
// import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
// import 'package:assest_managment/domain/model/organization/organization_model.dart';
// import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../core/utils/shared_prefs.dart';
//
//
// class AssetController extends BaseController {
//   // var assetList = <AssetModel>[].obs;
//   final  AssetService assetService = AssetService();
//
//   final UserService userService = UserService();
//   final OrganizationService organizationService = OrganizationService();
//
//   var assetData =Rxn<asset.AssetResponse>();
//   final branchList = <BranchByOrg>[].obs;
//   final departmentList = <DepartmentsByBranch>[].obs;
//   final selectedOrganization = Rxn<OrganizationResult>();
//   final organizationList = <OrganizationResult>[].obs;
//
//   // var isLoading = false.obs;
//
//   //final assetNameController = TextEditingController(); // Asset Name
//   final nameController = TextEditingController();
//   final uniqueIdController = TextEditingController();
//   final brandController = TextEditingController();
//   final modelController = TextEditingController();
//   final serialNumberController = TextEditingController();
//   final descriptionController = TextEditingController();
//   final selectedBranch = Rxn<BranchByOrg>();
//   final selectedDepartment = Rxn<DepartmentsByBranch>();
//
//   final TextEditingController assetSearchController = TextEditingController();
//
//   final statusOptions = ['UNASSIGNED', 'ASSIGNED', 'IN_USE', 'LOST', 'DAMAGED', 'IN_REPAIR', 'UNDER_MAINTENANCE', 'RETIRED', 'DISPOSED'];
//   var selectedStatus = RxnString();
//
//   final formKey = GlobalKey<FormState>();
//
//   var isLoading = false.obs;
//   var isPaginationLoading = false.obs;
//   var assetList = <AssetListData>[].obs;
//   ScrollController scrollController = ScrollController();
//   int currentPage = 1;
//   int totalPages = 1;
//   bool hasShownEndMessage = false;
//
//   // List<String> statusList = ["Active", "Inactive"];
//
//   // Static Branches & Departments
//   // var branches = <Branch>[
//   //   Branch(id: 1, name: 'Branch A1', organizationId: 1),
//   //   Branch(id: 2, name: 'Branch A2', organizationId: 1),
//   //   Branch(id: 3, name: 'Branch B1', organizationId: 2),
//   // ].obs;
//   //
//   // var departments = <Department>[
//   //   Department(id: 1, name: 'Dept A1', branchId: 1),
//   //   Department(id: 2, name: 'Dept A2', branchId: 2),
//   //   Department(id: 3, name: 'Dept B1', branchId: 3),
//   // ].obs;
//   //
//   // var selectedBranch = Rxn<Branch>();
//   // var selectedDepartment = Rxn<Department>();
//   //
//   // List<Department> get filteredDepartments => departments
//   //     .where((d) => d.branchId == selectedBranch.value?.id)
//   //     .toList();
//   //
//   // void onBranchSelected(Branch? branch) {
//   //   selectedBranch.value = branch;
//   //   selectedDepartment.value = null;
//   // }
//
//   @override
//   void onInit() async{
//     scrollController.addListener(() {
//       if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
//         getAssetList(isPagination: true);
//       }
//     });
//     super.onInit();
//     await initializeOrganization();
//     //fetchOrganizationById(organizationList.first.id.toString());
//     //getAllOrganizations();
//     getAssetList();
//   }
//
//   // Future<void> fetchAssets() async {
//   //  // showLoader();
//   //   assetList.value = await AssetService.fetchAssets();
//   //  // hideLoader();
//   // }
//
//   Future<void> getAssetList({String search = '',bool isPagination = false}) async {
//     if (isPagination) {
//       if (isPaginationLoading.value || currentPage > totalPages) {
//         return;
//       }
//     }
//     if(isPagination) {
//       isPaginationLoading.value = true;
//       update();
//     }
//     else {
//       isLoading.value = true;
//       currentPage = 1;
//       assetList.clear();
//     }
//
//     try {
//       final asset.AssetResponse response = await assetService.getAssetList(search: search,page: currentPage, limit: 10);
//       totalPages = response.data?.pagination?.totalPages ?? 1;
//       AppLogger.log("Page: $currentPage / Total Pages: $totalPages");
//
//       if (isPagination) {
//         assetList.addAll(response.data?.assets ?? []);
//       } else {
//         assetList.assignAll(response.data?.assets ?? []);
//       }
//
//       currentPage++;
//       if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
//         hasShownEndMessage = true;
//         Future.delayed(const Duration(milliseconds: 500), () {
//           showSuccessSnackBar(message: "No more assets");
//         });
//       }
//     } catch (e) {
//       AppLogger.logError("Error fetching asset list: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       isLoading.value = false;
//       isPaginationLoading.value = false;
//       update();
//     }
//   }
//
//   // Future<void> getAssetList() async {
//   //   showLoader();
//   //   try {
//   //     // Fetch asset list from the service
//   //     final asset.AssetResponse assets = await assetService.getAssetList();
//   //
//   //     // Assign the fetched assets to the observable list
//   //     assetData(assets);
//   //
//   //     AppLogger.log("Fetched assets successfully.");
//   //   } catch (e) {
//   //     AppLogger.logError("Error fetching asset list: $e");
//   //     showErrorSnackBar(message: AppString.defaultErrorMessage);
//   //   } finally {
//   //     hideLoader();
//   //   }
//   // }
//
//
//   Future<void> populateFieldsForEdit(AssetListData asset) async {
//     nameController.text = asset.assetName ?? '';
//     uniqueIdController.text = asset.id ?? '';
//     brandController.text = asset.brand ?? '';
//     serialNumberController.text = asset.serialNumber ?? '';
//     descriptionController.text = asset.description ?? '';
//     modelController.text = asset.model ?? '';
//     selectedStatus.value = asset.status;
//
//     final org = organizationList.firstWhereOrNull(
//             (o) => o.id == asset.company?.id.toString());
//     selectedOrganization.value = org;
//
//
//       final branch = branchList.firstWhereOrNull(
//               (b) => b.id == asset.branch?.id.toString());
//       selectedBranch.value = branch;
//
//       if (branch != null) {
//         await fetchDepartmentByBranchId(branch.id.toString());
//         final dept = departmentList.firstWhereOrNull(
//                 (d) => d.id == asset.department?.id.toString());
//         selectedDepartment.value = dept;
//       }
//
//
//   }
//   void onOrganizationSelected(OrganizationResult? org) async {
//     selectedOrganization.value = org;
//     selectedBranch.value = null;
//     selectedDepartment.value = null;
//     branchList.clear();
//     departmentList.clear();
//
//     if (org != null) {
//       await fetchBranchByOrgId(org.id.toString());
//     }
//   }
//
//   // Branch Selected
//   void onBranchSelected(BranchByOrg? branch) async {
//     selectedBranch.value = branch;
//     selectedDepartment.value = null;
//     departmentList.clear();
//
//     if (branch != null) {
//       await fetchDepartmentByBranchId(branch.id.toString());
//     }
//   }
//
//   Future<void> getAllOrganizations() async {
//     showLoader();
//     try {
//       final response = await organizationService.getOrganizationList();
//       AppLogger.log("organizationsList response: ${response.data.organizations.length}");
//
//       organizationList.value = response.data.organizations;
//     } catch (e) {
//       AppLogger.logError("Error fetching organizations: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//
//
//     Future<OrganizationResult?> fetchOrganizationById(String id) async {
//       showLoader();
//       try {
//         final response = await organizationService.getOrganizationById(id);
//
//         if (response != null && response.data.organizations.isNotEmpty) {
//           AppLogger.log("Organization fetched: ${response.data.organizations.first.organizationName}");
//           return response.data.organizations.first;
//         } else {
//           showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//         }
//       } catch (e) {
//         AppLogger.logError("Error fetching organization by ID: $e");
//         showErrorSnackBar(message: AppString.defaultErrorMessage);
//       } finally {
//         hideLoader();
//       }
//
//       return null;
//     }
//
//   }
//
//   // Future<void> getAllOrganizations() async {
//   //   showLoader();
//   //   try {
//   //     final response = await organizationService.getOrganizationList();
//   //     organizationList.value = response.organizations;
//   //   } catch (e) {
//   //     AppLogger.logError("Error fetching organizations: $e");
//   //     showErrorSnackBar(message: AppString.defaultErrorMessage);
//   //   } finally {
//   //     hideLoader();
//   //   }
//   // }
//   // Fetch Branches by Org ID
//   Future<void> fetchBranchByOrgId(String orgId) async {
//     showLoader();
//     try {
//       final response = await userService.getBranchListByOrgID(orgId);
//       branchList.value = response.data?.branches ?? [];
//     } catch (e) {
//       AppLogger.logError("Error fetching branches: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   // Fetch Departments by Branch ID
//   Future<void> fetchDepartmentByBranchId(String branchId) async {
//     showLoader();
//     try {
//       final response = await userService.getDepartmentByBranchId(branchId);
//       departmentList.value = response.data?.departments ?? [];
//     } catch (e) {
//       AppLogger.logError("Error fetching departments: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   Future<FetchOrganizationById?> fetchOrganizationById(String id) async {
//     showLoader();
//     try {
//       final response = await organizationService.getOrganizationById(id);
//
//       if (response != null && response.data.result.organizationName.isEmpty) {
//         AppLogger.log("Organization fetched: ${response.data.result.organizationName}");
//         return response.data.result;
//       } else {
//         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Error fetching organization by ID: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//
//     return null;
//   }
//
//
//   void clearFormFields() {
//     nameController.clear();
//     uniqueIdController.clear();
//     brandController.clear();
//     modelController.clear();
//     serialNumberController.clear();
//     descriptionController.clear();
//     selectedStatus.value = null;
//     selectedOrganization.value = null;
//     selectedBranch.value = null;
//     selectedDepartment.value = null;
//   }
//
//
//   // Future<void> addAsset() async {
//   //   if (!formKey.currentState!.validate()) return;
//   //
//   //   if (selectedStatus.value == null) {
//   //     showSuccessSnackBar(message: AppString.selectStatus);
//   //     return;
//   //   }
//   //
//   //   if (selectedBranch.value == null || selectedDepartment.value == null) {
//   //     Get.snackbar("Error", "Please select branch and department");
//   //     return;
//   //   }
//   //
//   //   showLoader();
//   //   await createAsset();
//   //   // final newAsset = AssetModel(
//   //   //   id: DateTime.now().millisecondsSinceEpoch,
//   //   //   name: nameController.text.trim(),
//   //   //   uniqueId: uniqueIdController.text.trim(),
//   //   //   brand: brandController.text.trim(),
//   //   //   model: modelController.text.trim(),
//   //   //   serialNumber: serialNumberController.text.trim(),
//   //   //   status: selectedStatus.value!,
//   //   //   description: descriptionController.text.trim(),
//   //   //   branchId: selectedBranch.value!.id,
//   //   //   departmentId: selectedDepartment.value!.id,
//   //   // );
//   //
//   //   // await AssetService.addAsset(newAsset);
//   //   // assetList.add(newAsset);
//   //   clearFormFields();
//   //   hideLoader();
//   //   Get.back();
//   //   Get.snackbar("Success", "Asset added successfully");
//   // }
//
//
//   Future<void> deleteAsset(String assetId, DeleteAssetRequest requestData) async {
//     showLoader();
//     try {
//       final response = await assetService.deleteAsset(assetId, requestData);
//
//       if (response != null ) {
//         await getAssetList(); // Refresh asset list
//         Get.back(); // Close any modal/dialog if open
//         showSuccessSnackBar(message: response.message);
//       } else {
//         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Delete asset error: $e");
//       showErrorSnackBar(message: e.toString());
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//   // Future<void> updateAsset(int id) async {
//   //   if (!formKey.currentState!.validate()) return;
//   //
//   //   // if (selectedStatus.value == null ||
//   //   //     selectedBranch.value == null ||
//   //   //     selectedDepartment.value == null) {
//   //   //   Get.snackbar("Error", "Please complete all fields");
//   //   //   return;
//   //   // }
//   //   //
//   //   // showLoader();
//   //   // final updated = AssetModel(
//   //   //   id: id,
//   //   //   name: nameController.text.trim(),
//   //   //   uniqueId: uniqueIdController.text.trim(),
//   //   //   brand: brandController.text.trim(),
//   //   //   model: modelController.text.trim(),
//   //   //   serialNumber: serialNumberController.text.trim(),
//   //   //   status: selectedStatus.value!,
//   //   //   description: descriptionController.text.trim(),
//   //   //   branchId: selectedBranch.value!.id,
//   //   //   departmentId: selectedDepartment.value!.id,
//   //   // );
//   //   //
//   //   // await AssetService.updateAsset(updated);
//   //   // final index = assetList.indexWhere((a) => a.id == id);
//   //   // if (index != -1) assetList[index] = updated;
//   //
//   //   clearFormFields();
//   //   hideLoader();
//   //   Get.back();
//   //   Get.snackbar("Updated", "Asset updated successfully");
//   // }
//
//   Future<void> updateAsset(String id, StandardAssetRequest data) async {
//     showLoader();
//     try {
//       final StandardAssetRequest request = StandardAssetRequest(
//         assetName: data.assetName,
//         uniqueId: data.uniqueId,
//         brand: data.brand,
//         model: data.model,
//         serialNumber: data.serialNumber,
//         status: data.status,
//         description: data.description,
//         branchId: data.branchId,
//         departmentId: data.departmentId,
//         companyId: data.companyId,
//       );
//
//       final UpdateAssetResponse? updateAssetResponse =
//       await assetService.updateAssetById(id, request);
//
//       if (updateAssetResponse != null ) {
//         await getAssetList(); // optional refresh
//         Get.back();
//         showSuccessSnackBar(
//           message: updateAssetResponse.message,
//         );
//       } else {
//         showErrorSnackBar(
//           message: updateAssetResponse?.message ?? AppString.defaultErrorMessage,
//         );
//       }
//     } catch (e) {
//       AppLogger.logError("Error updating asset: $e");
//       showErrorSnackBar(message: e.toString());
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//   @override
//   void onClose() {
//     nameController.dispose();
//     uniqueIdController.dispose();
//     brandController.dispose();
//     modelController.dispose();
//     serialNumberController.dispose();
//     descriptionController.dispose();
//     super.onClose();
//   }
//
//   StandardAssetRequest _createAssetModel() {
//     return StandardAssetRequest(
//       assetName: nameController.text.trim(),
//       uniqueId: uniqueIdController.text.trim(),
//       brand: brandController.text.trim(),
//       model: modelController.text.trim(),
//       serialNumber: serialNumberController.text.trim(),
//       status: selectedStatus.value ?? "ACTIVE",
//       description: descriptionController.text.trim(),
//       branchId: selectedBranch.value?.id ?? "",
//       departmentId: selectedDepartment.value?.id ?? "",
//       companyId: selectedOrganization.value?.id ?? "",
//     );
//   }
//
//   bool _validateAssetForm() {
//     if (nameController.text.trim().isEmpty ||
//         selectedOrganization.value == null ||
//         selectedBranch.value == null ||
//         selectedDepartment.value == null ||
//         selectedStatus.value == null) {
//       showErrorSnackBar(message: AppString.completeAllDetails);
//       return false;
//     }
//     return true;
//   }
//
//   Future<void> createAsset() async {
//     if (!_validateAssetForm()) return;
//
//     showLoader();
//     try {
//       final request = _createAssetModel();
//       final response = await assetService.createAsset(request);
// print("${request.toJson().toString()}");
//       if (response?.success == true ) {
//         await getAssetList();
//         clearFormFields();
//         Get.back();
//         showSuccessSnackBar(message: response?.message ?? '');
//       } else {
//         showErrorSnackBar(message: response?.message ?? '');
//       }
//     } catch (e) {
//       AppLogger.logError("Create asset error: $e");
//       showErrorSnackBar(message: e.toString());
//     } finally {
//       hideLoader();
//     }
//   }
//
//   Future<void> initializeOrganization() async {
//     showLoader();
//     try {
//       final userOrgId = await SharedPreference.getUserOrganizationId();
//
//       if (userOrgId == null) {
//         showErrorSnackBar(message: "Organization ID not found in Shared Preferences");
//         return;
//       }
//
//       final org = await fetchOrganizationById(userOrgId);
//
//       AppLogger.log("Fetched organization: ${org?.organizationName}");
//       if (org != null) {
//         selectedOrganization.value = org;
//         organizationList.value = [org]; // keep list if needed later
//         await fetchBranchByOrgId(org.id.toString());
//       }
//     } catch (e) {
//       AppLogger.logError("Initialization Error: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//
// }


import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/assest_service.dart';
import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/data/service/user_service.dart';
import 'package:assest_managment/domain/model/asset/create_asset/create_asset_request_model.dart';
import 'package:assest_managment/domain/model/asset/standard_asset_request/standard_asset_request_model.dart';
import 'package:assest_managment/domain/model/asset/delete_asset/delete_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart' as asset;
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/asset/update_asset/update_asset_response_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart' as fetchOrg;
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/shared_prefs.dart';

class AssetController extends BaseController {
  final AssetService assetService = AssetService();
  final UserService userService = UserService();
  final OrganizationService organizationService = OrganizationService();

  var assetData = Rxn<asset.AssetResponse>();
  final branchList = <BranchByOrg>[].obs;
  final departmentList = <DepartmentsByBranch>[].obs;
  final selectedOrganization = Rxn<fetchOrg.OrganizationResult>();
  final organizationList = <OrganizationResult>[].obs;
  final fetchOrganizationList = <fetchOrg.OrganizationResult>[].obs;

  final nameController = TextEditingController();
  final uniqueIdController = TextEditingController();
  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final serialNumberController = TextEditingController();
  final descriptionController = TextEditingController();
  final assetSearchController = TextEditingController();
  final RxBool isFirstFetchDone = false.obs;


  final selectedBranch = Rxn<BranchByOrg>();
  final selectedDepartment = Rxn<DepartmentsByBranch>();

  final statusOptions = [
    'UNASSIGNED', 'ASSIGNED', 'IN_USE', 'LOST', 'DAMAGED',
    'IN_REPAIR', 'UNDER_MAINTENANCE', 'RETIRED', 'DISPOSED'
  ];
  var selectedStatus = RxnString();

  final formKey = GlobalKey<FormState>();

  var isLoading = false.obs;
  var isPaginationLoading = false.obs;
  var assetList = <AssetListData>[].obs;
  ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  bool hasShownEndMessage = false;

  final RxString createdFrom = ''.obs;
  final RxString createdTo = ''.obs;
  final RxString selectedDate = ''.obs;
  // final RxString updatedFrom = ''.obs;
  // final RxString updatedTo = ''.obs;

  // Error text fields
  final RxString nameError = ''.obs;
  final RxString uniqueIdError = ''.obs;
  final RxString brandError = ''.obs;
  final RxString modelError = ''.obs;
  final RxString serialNumberError = ''.obs;
  final RxString descriptionError = ''.obs;

// Dirty tracking
  final RxBool isNameDirty = false.obs;
  final RxBool isUniqueIdDirty = false.obs;
  final RxBool isBrandDirty = false.obs;
  final RxBool isModelDirty = false.obs;
  final RxBool isSerialDirty = false.obs;
  final RxBool isDescriptionDirty = false.obs;


  final TextEditingController organizationTextController = TextEditingController();



  @override
  void onInit() async {
    initializeValidationListeners();
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
        getAssetList(isPagination: true);
      }
    });
    super.onInit();
    await initializeOrganization();
    getAssetList();
  }

  Future<void> getAssetList({String search = '', bool isPagination = false}) async {
    if (isPagination) {
      if (isPaginationLoading.value || currentPage > totalPages) return;
      isPaginationLoading.value = true;
      update();
    } else {
      isLoading.value = true;
      currentPage = 1;
      assetList.clear();
    }

    try {
      final response = await assetService.getAssetList(
        search: search,
        page: currentPage,
        limit: 10,
        createdFrom: createdFrom.value.isNotEmpty ? createdFrom.value : null,
        createdTo: createdTo.value.isNotEmpty ? createdTo.value : null,
        //selectedDate: selectedDate.value.isNotEmpty ? selectedDate.value : null,
      );
      // final asset.AssetResponse response = await assetService.getAssetList(
      //   search: search,
      //   page: currentPage,
      //   limit: 10,
      // );

      totalPages = response.data?.pagination?.totalPages ?? 1;
      AppLogger.log("Page: $currentPage / Total Pages: $totalPages");

      if (isPagination) {
        assetList.addAll(response.data?.assets ?? []);
      } else {
        assetList.assignAll(response.data?.assets ?? []);
      }

      currentPage++;

      if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
        hasShownEndMessage = true;
        // Future.delayed(const Duration(milliseconds: 500), () {
        //   showSuccessSnackBar(message: "No more assets");
        // });
      }
    } catch (e) {
      AppLogger.logError("Error fetching asset list: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      isFirstFetchDone.value = true;
      update();
    }
  }

  Future<void> populateFieldsForEdit(AssetListData asset) async {
    nameController.text = asset.assetName ?? '';
    uniqueIdController.text = asset.id ?? '';
    brandController.text = asset.brand ?? '';
    serialNumberController.text = asset.serialNumber ?? '';
    descriptionController.text = asset.description ?? '';
    modelController.text = asset.model ?? '';
    selectedStatus.value = asset.status;
    // final org = asset.company?.organizationName ?? '';
    // selectedOrganization.value = fetchOrganizationList.firstWhereOrNull((o) => o.organizationName == org);
    final org = fetchOrganizationList.firstWhereOrNull((o) => o.id == asset.company?.id);
    selectedOrganization.value = org;
    organizationTextController.text = org?.organizationName ?? '';


    final branch = branchList.firstWhereOrNull((b) => b.id == asset.branch?.id);
    selectedBranch.value = branch;

    if (branch != null) {
      await fetchDepartmentByBranchId(branch.id.toString());
      final dept = departmentList.firstWhereOrNull((d) => d.id == asset.department?.id);
      selectedDepartment.value = dept;
    }
  }

  void onOrganizationSelected(fetchOrg.OrganizationResult? org) async {
    selectedOrganization.value = org;
    selectedBranch.value = null;
    selectedDepartment.value = null;
    branchList.clear();
    departmentList.clear();

    if (org != null) {
      await fetchBranchByOrgId(org.id);
    }
  }

  void onBranchSelected(BranchByOrg? branch) async {
    selectedBranch.value = branch;
    selectedDepartment.value = null;
    departmentList.clear();

    if (branch != null) {
      await fetchDepartmentByBranchId(branch.id.toString());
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

  Future<fetchOrg.FetchOrganizationById?> fetchOrganizationById(String id) async {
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

  Future<void> fetchBranchByOrgId(String orgId) async {
    showLoader();
    try {
      final response = await userService.getBranchListByOrgID(orgId);
      branchList.value = response.data?.branches ?? [];
    } catch (e) {
      AppLogger.logError("Error fetching branches: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> fetchDepartmentByBranchId(String branchId) async {
    showLoader();
    try {
      final response = await userService.getDepartmentByBranchId(branchId);
      departmentList.value = response.data?.departments ?? [];
    } catch (e) {
      AppLogger.logError("Error fetching departments: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }


  void clearFormFields() {
    nameController.clear();
    uniqueIdController.clear();
    brandController.clear();
    modelController.clear();
    serialNumberController.clear();
    descriptionController.clear();
    selectedStatus.value = null;
    organizationTextController.clear();
    selectedBranch.value = null;
    selectedDepartment.value = null;

    // Reset errors
    nameError.value = '';
    uniqueIdError.value = '';
    brandError.value = '';
    modelError.value = '';
    serialNumberError.value = '';
    descriptionError.value = '';

    // Reset dirty flags
    isNameDirty.value = false;
    isUniqueIdDirty.value = false;
    isBrandDirty.value = false;
    isModelDirty.value = false;
    isSerialDirty.value = false;
    isDescriptionDirty.value = false;
  }


  // void clearFormFields() {
  //   nameController.clear();
  //   uniqueIdController.clear();
  //   brandController.clear();
  //   modelController.clear();
  //   serialNumberController.clear();
  //   descriptionController.clear();
  //   selectedStatus.value = null;
  //   organizationTextController.clear();
  //   //selectedOrganization.value = null;
  //   selectedBranch.value = null;
  //   selectedDepartment.value = null;
  // }

  Future<void> deleteAsset(String assetId, DeleteAssetRequest requestData) async {
    showLoader();
    try {
      final response = await assetService.deleteAsset(assetId, requestData);
      if (response != null) {
        await getAssetList();
        Get.back();
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete asset error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

  Future<void> updateAsset(String id, StandardAssetRequest data) async {
    showLoader();
    try {
      final request = StandardAssetRequest(
        assetName: data.assetName,
        uniqueId: data.uniqueId,
        brand: data.brand,
        model: data.model,
        serialNumber: data.serialNumber,
        status: data.status,
        description: data.description,
        branchId: data.branchId,
        departmentId: data.departmentId,
        companyId: data.companyId,
      );

      final response = await assetService.updateAssetById(id, request);

      if (response != null) {
        await getAssetList();
        Get.back();
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error updating asset: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

  CreateAssetRequest _createAssetModel() {
    return CreateAssetRequest(
      assetName: nameController.text.trim(),
      uniqueId: uniqueIdController.text.trim(),
      brand: brandController.text.trim(),
      model: modelController.text.trim(),
      serialNumber: serialNumberController.text.trim(),
      status: selectedStatus.value ?? "ACTIVE",
      description: descriptionController.text.trim(),
      branchId: selectedBranch.value?.id ?? "",
      departmentId: selectedDepartment.value?.id ?? "",
      companyId: selectedOrganization.value?.id ?? "",
    );
  }

  bool _validateAssetForm() {
    if (nameController.text.trim().isEmpty ||
         selectedBranch.value == null ||
        selectedDepartment.value == null ||
        selectedStatus.value == null) {
      showErrorSnackBar(message: AppString.completeAllDetails);
      return false;
    }
    return true;
  }

  Future<void> createAsset() async {
    if (!_validateAssetForm()) return;

    showLoader();
    try {
      final request = _createAssetModel();
      final response = await assetService.createAsset(request);

      AppLogger.log(request.toJson().toString());

      if (response?.success == true) {
        await getAssetList();
        clearFormFields();
        Get.back();
        showSuccessSnackBar(message: response?.message ?? '');
      } else {
        showErrorSnackBar(message: response?.message ?? '');
      }
    } catch (e) {
      AppLogger.logError("Create asset error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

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
        organizationTextController.text = org.organizationName ?? '';
        fetchOrganizationList.value = [org]; // ✅ Important to make edit mode work
        await fetchBranchByOrgId(org.id);
        // selectedOrganization.value = org;
        // //organizationList.value = [org];
        // await fetchBranchByOrgId(org.id);
      }
    } catch (e) {
      AppLogger.logError("Initialization Error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }


  void initializeValidationListeners() {
    nameController.addListener(() {
      if (isNameDirty.value) {
        nameError.value = Validators.validateInput(nameController.text, AppString.lcAssetName, 3) ?? '';
      }
    });

    uniqueIdController.addListener(() {
      if (isUniqueIdDirty.value) {
        uniqueIdError.value = Validators.validateInput(uniqueIdController.text, AppString.lcUniqueId, 3) ?? '';
      }
    });

    brandController.addListener(() {
      if (isBrandDirty.value) {
        brandError.value = Validators.validateInput(brandController.text, AppString.lcBrand, 3) ?? '';
      }
    });

    modelController.addListener(() {
      if (isModelDirty.value) {
        modelError.value = Validators.validateInput(modelController.text, AppString.lcModel, 3) ?? '';
      }
    });

    serialNumberController.addListener(() {
      if (isSerialDirty.value) {
        serialNumberError.value = Validators.validateInput(serialNumberController.text, AppString.lcSerialNumber, 3) ?? '';
      }
    });

    descriptionController.addListener(() {
      if (isDescriptionDirty.value) {
        descriptionError.value = Validators.validateInput(descriptionController.text, AppString.description, 3) ?? '';
      }
    });
  }


  @override
  void onClose() {
    nameController.dispose();
    uniqueIdController.dispose();
    brandController.dispose();
    modelController.dispose();
    serialNumberController.dispose();
    descriptionController.dispose();
    assetSearchController.dispose();
    organizationTextController.dispose();
    super.onClose();
  }
}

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

  final RxString departmentError = ''.obs;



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
    departmentError.value = '';

    // Reset dirty flags
    isNameDirty.value = false;
    isUniqueIdDirty.value = false;
    isBrandDirty.value = false;
    isModelDirty.value = false;
    isSerialDirty.value = false;
    isDescriptionDirty.value = false;
  }



  Future<void> deleteAsset(String assetId, DeleteAssetRequest requestData) async {
    showLoader();
    try {
      final response = await assetService.deleteAsset(assetId, requestData);
      if (response?.statusCode == 200) {
        await getAssetList();
        Get.back();
        showSuccessSnackBar(message: response!.message);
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

      if (response?.status == 200) {
        await getAssetList();
        Get.back();
        showSuccessSnackBar(message: response!.message);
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

      if (response?.status == 201 || response?.status == 200) {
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
        fetchOrganizationList.value = [org];
        await fetchBranchByOrgId(org.id);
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

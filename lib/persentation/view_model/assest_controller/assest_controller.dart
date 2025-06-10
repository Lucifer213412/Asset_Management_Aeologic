import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/assest_service.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart' as asset;
import 'package:assest_managment/domain/model/asset/getAsset/asset_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AssetController extends BaseController {
  var assetList = <AssetModel>[].obs;
  final  AssetService assetService = AssetService();
  var assetData =Rxn<asset.AssetResponse>();
 // var isLoading = false.obs;

  final nameController = TextEditingController();
  final uniqueIdController = TextEditingController();
  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final serialNumberController = TextEditingController();
  final descriptionController = TextEditingController();

  final statusOptions = ['Active', 'In Use', 'Maintenance'];
  var selectedStatus = RxnString();

  final formKey = GlobalKey<FormState>();


  // Static Branches & Departments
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

  var selectedBranch = Rxn<Branch>();
  var selectedDepartment = Rxn<Department>();

  List<Department> get filteredDepartments => departments
      .where((d) => d.branchId == selectedBranch.value?.id)
      .toList();

  void onBranchSelected(Branch? branch) {
    selectedBranch.value = branch;
    selectedDepartment.value = null;
  }

  @override
  void onInit() {
    super.onInit();
    fetchAssets();
    getAssetList();
  }

  Future<void> fetchAssets() async {
   // showLoader();
    assetList.value = await AssetService.fetchAssets();
   // hideLoader();
  }

  Future<void> getAssetList() async {
    showLoader();
    try {
      // Fetch asset list from the service
      final asset.AssetResponse assets = await assetService.getAssetList();

      // Assign the fetched assets to the observable list
      assetData(assets);

      AppLogger.log("Fetched assets successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching asset list: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }


  void populateFieldsForEdit(AssetModel asset) {
    nameController.text = asset.name;
    uniqueIdController.text = asset.uniqueId;
    brandController.text = asset.brand;
    serialNumberController.text = asset.serialNumber;
    descriptionController.text = asset.description;
    modelController.text = asset.model;
    selectedStatus.value = asset.status;


    selectedBranch.value =
        branches.firstWhereOrNull((b) => b.id == asset.branchId);
    onBranchSelected(selectedBranch.value);

    selectedDepartment.value =
        departments.firstWhereOrNull((d) => d.id == asset.departmentId);

  }

  void clearFormFields() {
    nameController.clear();
    uniqueIdController.clear();
    brandController.clear();
    modelController.clear();
    serialNumberController.clear();
    descriptionController.clear();
    selectedStatus.value = null;
    selectedBranch.value = null;
    selectedDepartment.value = null;
  }


  Future<void> addAsset() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedStatus.value == null) {
      showSuccessSnackBar(message: AppString.selectStatus);
      return;
    }

    if (selectedBranch.value == null || selectedDepartment.value == null) {
      Get.snackbar("Error", "Please select branch and department");
      return;
    }

    showLoader();

    final newAsset = AssetModel(
      id: DateTime.now().millisecondsSinceEpoch,
      name: nameController.text.trim(),
      uniqueId: uniqueIdController.text.trim(),
      brand: brandController.text.trim(),
      model: modelController.text.trim(),
      serialNumber: serialNumberController.text.trim(),
      status: selectedStatus.value!,
      description: descriptionController.text.trim(),
      branchId: selectedBranch.value!.id,
      departmentId: selectedDepartment.value!.id,
    );

    await AssetService.addAsset(newAsset);
    assetList.add(newAsset);
    clearFormFields();
    hideLoader();
    Get.back();
    Get.snackbar("Success", "Asset added successfully");
  }


  Future<void> deleteAsset(int id) async {
    showLoader();
    await AssetService.deleteAsset(id);
    assetList.removeWhere((a) => a.id == id);
    hideLoader();
    Get.snackbar("Deleted", "Asset removed");
  }

  Future<void> updateAsset(int id) async {
    if (!formKey.currentState!.validate()) return;

    if (selectedStatus.value == null ||
        selectedBranch.value == null ||
        selectedDepartment.value == null) {
      Get.snackbar("Error", "Please complete all fields");
      return;
    }

    showLoader();
    final updated = AssetModel(
      id: id,
      name: nameController.text.trim(),
      uniqueId: uniqueIdController.text.trim(),
      brand: brandController.text.trim(),
      model: modelController.text.trim(),
      serialNumber: serialNumberController.text.trim(),
      status: selectedStatus.value!,
      description: descriptionController.text.trim(),
      branchId: selectedBranch.value!.id,
      departmentId: selectedDepartment.value!.id,
    );

    await AssetService.updateAsset(updated);
    final index = assetList.indexWhere((a) => a.id == id);
    if (index != -1) assetList[index] = updated;

    clearFormFields();
    hideLoader();
    Get.back();
    Get.snackbar("Updated", "Asset updated successfully");
  }

  @override
  void onClose() {
    nameController.dispose();
    uniqueIdController.dispose();
    brandController.dispose();
    modelController.dispose();
    serialNumberController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}

import 'package:assest_managment/data/service/assest_service.dart';
import 'package:assest_managment/domain/model/asset/asset_model.dart';
import 'package:assest_managment/domain/model/create_user/create_user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AssetController extends GetxController {
  var assetList = <AssetModel>[].obs;
  var isLoading = false.obs;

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
  }

  Future<void> fetchAssets() async {
    isLoading.value = true;
    assetList.value = await AssetService.fetchAssets();
    isLoading.value = false;
  }

  Future<void> addAsset() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedStatus.value == null) {
      Get.snackbar("Error", "Please select a status");
      return;
    }

    if (selectedBranch.value == null || selectedDepartment.value == null) {
      Get.snackbar("Error", "Please select branch and department");
      return;
    }

    isLoading.value = true;

    final newAsset = AssetModel(
      id: DateTime.now().millisecondsSinceEpoch,
      name: nameController.text.trim(),
      uniqueId: uniqueIdController.text.trim(),
      brand: brandController.text.trim(),
      model: modelController.text.trim(),
      serialNumber: serialNumberController.text.trim(),
      status: selectedStatus.value!,
      description: descriptionController.text.trim(),
      branch: selectedBranch.value!.name,
      department: selectedDepartment.value!.name,
    );

    await AssetService.addAsset(newAsset);
    assetList.add(newAsset);
    clearForm();
    isLoading.value = false;
    Get.back();
    Get.snackbar("Success", "Asset added successfully");
  }

  void clearForm() {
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

  void populateFormForEdit(AssetModel asset) {
    nameController.text = asset.name;
    uniqueIdController.text = asset.uniqueId;
    brandController.text = asset.brand;
    modelController.text = asset.model;
    serialNumberController.text = asset.serialNumber;
    descriptionController.text = asset.description;
    selectedStatus.value = asset.status;
    selectedBranch.value = branches.firstWhereOrNull((b) => b.name == asset.branch);
    selectedDepartment.value = departments.firstWhereOrNull((d) => d.name == asset.department);
  }

  Future<void> deleteAsset(int id) async {
    isLoading.value = true;
    await AssetService.deleteAsset(id);
    assetList.removeWhere((a) => a.id == id);
    isLoading.value = false;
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

    isLoading.value = true;
    final updated = AssetModel(
      id: id,
      name: nameController.text.trim(),
      uniqueId: uniqueIdController.text.trim(),
      brand: brandController.text.trim(),
      model: modelController.text.trim(),
      serialNumber: serialNumberController.text.trim(),
      status: selectedStatus.value!,
      description: descriptionController.text.trim(),
      branch: selectedBranch.value!.name,
      department: selectedDepartment.value!.name,
    );

    await AssetService.updateAsset(updated);
    final index = assetList.indexWhere((a) => a.id == id);
    if (index != -1) assetList[index] = updated;

    clearForm();
    isLoading.value = false;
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

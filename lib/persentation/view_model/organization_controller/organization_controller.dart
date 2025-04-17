import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class OrganizationController extends GetxController {
  var organizationList = <Organization>[].obs;
  var selectedIds = <int>{}.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    fetchData();
    super.onInit();
  }

  Future<void> fetchData() async {
    isLoading.value = true;
    final data = await OrganizationService.fetchOrganizations();
    organizationList.assignAll(data);
    isLoading.value = false;
  }

  void addOrganization(String name) {
    final id = DateTime.now().millisecondsSinceEpoch;
    organizationList.add(Organization(id: id, name: name));
  }

  void updateOrganization(int id, String newName) {
    final index = organizationList.indexWhere((org) => org.id == id);
    if (index != -1) {
      organizationList[index] = Organization(id: id, name: newName);
    }
  }

  Future<bool> showDeleteConfirmationDialog({required String title, required String content}) async {
    return await Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Yes'),
          ),
        ],
      ),
    ) ?? false;
  }

  // void deleteSelected() async {
  //   bool isConfirmed = await showDeleteConfirmationDialog(
  //     title: 'Delete Selected Organizations',
  //     content: 'Are you sure you want to delete all selected organizations?',
  //   );
  //
  //   if (isConfirmed) {
  //     organizationList.removeWhere((org) => selectedIds.contains(org.id));
  //     selectedIds.clear();
  //   } else {
  //     // Reset selection state if user cancels
  //     selectedIds.clear();
  //   }
  // }
  // void deleteOrganization(int id, String name) async {
  //   bool isConfirmed = await showDeleteConfirmationDialog(
  //     title: 'Delete Organization',
  //     content: 'Are you sure you want to delete the organization "$name"?',
  //   );
  //
  //   if (isConfirmed) {
  //     organizationList.removeWhere((org) => org.id == id);
  //     selectedIds.remove(id);
  //   } else {
  //     // Reset selection state if user cancels
  //     selectedIds.remove(id);
  //   }
  // }
  Future<void> deleteOrganizationById(int id, ) async {
    organizationList.removeWhere((org) => org.id == id);
    selectedIds.remove(id);
    selectedIds.clear();
  }

  Future<void> deleteSelectedOrganization() async {
    organizationList.removeWhere((org) => selectedIds.contains(org.id));
    selectedIds.clear();
  }
  void toggleSelection(int id) {
    selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  void toggleSelectAll(bool isSelected) {
    if (isSelected) {
      selectedIds.addAll(organizationList.map((e) => e.id));
    } else {
      selectedIds.clear();
    }


  }
}

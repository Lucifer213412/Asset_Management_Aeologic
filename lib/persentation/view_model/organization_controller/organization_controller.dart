import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class OrganizationController extends BaseController {
  final OrganizationService organizationService = OrganizationService();
  var dummyOrganizationList = <DummyOrganization>[].obs;
  var organizationList = <OrganizationList>[].obs;

  var selectedIds = <int>{}.obs;
  //var isLoading = false.obs;

  @override
  void onInit() {
    fetchData();
    getAllOrganizations();
    super.onInit();
  }


  Future<void> fetchData() async {
    try {
    //  isLoading.value = true;
      final data = await OrganizationService.fetchOrganizations();
      dummyOrganizationList.assignAll(data);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load organizations');
    } finally {
  //    isLoading.value = false;
    }
  }
  Future<void> getAllOrganizations() async {
    showLoader();
    try {
      // Fetch user list from the service
      final OrganizationResponse organizationResponse = await organizationService.getOrganizationList();

      // Update observable list
      organizationList.value = organizationResponse.data;

      AppLogger.log("Fetched ${organizationList.length} users successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }



  void addOrganization(String name) {
    final id = DateTime.now().millisecondsSinceEpoch;
    dummyOrganizationList.add(DummyOrganization(id: id, name: name));
  }

  void updateOrganization(int id, String newName) {
    final index = dummyOrganizationList.indexWhere((org) => org.id == id);
    if (index != -1) {
      dummyOrganizationList[index] = DummyOrganization(id: id, name: newName);
    }
  }



  Future<void> deleteOrganizationById(int id, ) async {
    dummyOrganizationList.removeWhere((org) => org.id == id);
    selectedIds.remove(id);
    selectedIds.clear();
  }

  Future<void> deleteSelectedOrganization() async {
    dummyOrganizationList.removeWhere((org) => selectedIds.contains(org.id));
    selectedIds.clear();
  }
  void toggleSelection(int id) {
    selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  void toggleSelectAll(bool isSelected) {
    if (isSelected) {
      selectedIds.addAll(dummyOrganizationList.map((e) => e.id));
    } else {
      selectedIds.clear();
    }


  }
}

import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OrganizationController extends BaseController {
  final OrganizationService organizationService = OrganizationService();

  RxList<OrganizationResult> organizationList = <OrganizationResult>[].obs;
  RxSet<String> selectedIds = <String>{}.obs;

  int currentPage = 1;
  int totalPages = 1;
  RxBool isPaginationLoading = false.obs;
  bool hasShownEndMessage = false;
  RxBool hasMoreData = true.obs;
  final ScrollController scrollController = ScrollController();

  final RxString createdFrom = ''.obs;
  final RxString createdTo = ''.obs;
  final RxString selectedDate = ''.obs;
  // final RxString updatedFrom = ''.obs;
  // final RxString updatedTo = ''.obs;


  final RxBool isLoading = false.obs;

  final RxBool isFirstFetchDone = false.obs;



  final TextEditingController organizationSearchController = TextEditingController();
  RxString organizationNameFilter = ''.obs;

  @override
  void onInit() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 50) {
        getAllOrganizations(isPagination: true);
      }
    });
    super.onInit();
    getAllOrganizations();
  }

  Future<void> getAllOrganizations({
    String search = '',
    bool isPagination = false,
  }) async
  {
    if (isPagination) {
      if (isPaginationLoading.value || currentPage > totalPages) {
        return;
      }
    }

    if (isPagination) {
      isPaginationLoading.value = true;
      update();
    } else {
      isLoading.value = true;
      currentPage = 1;
      organizationList.clear();
    }

    try {
      final response = await organizationService.getOrganizationList(
        search: search,
        page: currentPage,
        limit: 10,
      );

      final data = response.data;
      totalPages = data.pagination.totalPages;

      final filtered = applyFrontendFilters(data.organizations);

      if (isPagination) {
        organizationList.addAll(filtered);
      } else {
        organizationList.assignAll(filtered);
      }


      currentPage++;
      if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
        hasShownEndMessage = true;
        // Future.delayed(const Duration(milliseconds: 500), () {
        //   showSuccessSnackBar(message: "No more organizations");
        // });
      }
    } catch (e) {
      AppLogger.logError("Error fetching organizations: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      isFirstFetchDone.value = true;
      update();
    }
  }


  Future<void> addOrganization(String name) async {
    showLoader();
    try {
      final request = StandardOrganizationRequest(organizationName: name);
      final response = await organizationService.createOrganization(request);

      if (response.statusCode == 200 || response.statusCode == 201) {
        await getAllOrganizations();
        Get.back();
        showSuccessSnackBar(message: response.message ?? "Organization created successfully.");
      } else {
        if(response.message == "Organization creation failed"){
          showErrorSnackBar(message: "Organization Name Already Exists");
        } else {
          showErrorSnackBar(
              message: response.message ?? AppString.defaultErrorMessage);
        }
        //showErrorSnackBar(message: response.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error creating organization: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> updateOrganization(String id, StandardOrganizationRequest data) async {
    showLoader();
    try {
      final response = await organizationService.updateOrganizationById(id, data);

      if (response?.statusCode == 200 || response?.statusCode == 201) {
        await getAllOrganizations();
        Get.back();
        showSuccessSnackBar(message: response?.message ?? 'Organization updated successfully.');
      } else {
        AppLogger.logError("Error updating organization: ${response?.message}");
        if(response?.message == "Failed to update organization"){
          showErrorSnackBar(message: "Organization Name Already Exists");
        } else {
          showErrorSnackBar(
              message: response?.message ?? AppString.defaultErrorMessage);
        }
      }
    } catch (e) {
      AppLogger.logError("Error updating organization: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> deleteOrganizationById(String id) async {
    showLoader();
    Get.back();
    try {
      final response = await organizationService.deleteOrganization(id);

      if (response != null) {
        await getAllOrganizations();  // Refetch fresh list
        //organizationList.refresh();   // Force UI update

        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete organization error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }


  Future<void> deleteSelectedOrganization() async {
    showLoader();
    try {
      for (var id in selectedIds) {
        await organizationService.deleteOrganization(id);
      }
      await getAllOrganizations();
      showSuccessSnackBar(message: "Selected organizations deleted successfully.");
    } catch (e) {
      AppLogger.logError("Bulk delete error: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      selectedIds.clear();
      hideLoader();
    }
  }





  void toggleSelection(String id) {
    selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  void toggleSelectAll(bool isSelected) {
    if (isSelected) {
      selectedIds.addAll(organizationList.map((e) => e.id!).toList());
    } else {
      selectedIds.clear();
    }
  }



  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }


  List<OrganizationResult> applyFrontendFilters(List<OrganizationResult> originalList) {
    return originalList.where((org) {
      final created = DateTime.tryParse(org.createdAt ?? '');

      final fromCreated = createdFrom.value.isEmpty ? null : DateTime.tryParse(createdFrom.value);
      final toCreated = createdTo.value.isEmpty ? null : DateTime.tryParse(createdTo.value);
      final selected = selectedDate.value.isEmpty ? null : DateTime.tryParse(selectedDate.value);

      final isCreatedMatch = (fromCreated == null || (created != null && !created.isBefore(fromCreated))) &&
          (toCreated == null || (created != null && !created.isAfter(toCreated)));

      final isSelectedMatch = selected == null || (created != null && created.year == selected.year && created.month == selected.month && created.day == selected.day);

      return isCreatedMatch && isSelectedMatch;
    }).toList();
  }

}


// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/app_logger.dart';
// import 'package:assest_managment/data/service/organization_service.dart';
// import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
// import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
// import 'package:assest_managment/domain/model/organization/organization_model.dart';
// import 'package:assest_managment/domain/model/organization/update_organization/update_organization_by_id_model.dart';
// import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
// import 'package:get/get.dart';
//
// class OrganizationController extends BaseController {
//   final OrganizationService organizationService = OrganizationService();
//
//   var organizationList = <OrganizationList>[].obs;
//   var selectedIds = <int>{}.obs;
//
//   @override
//   void onInit() {
//     fetchData();
//     getAllOrganizations();
//     super.onInit();
//   }
//
//   Future<void> fetchData() async {
//     try {
//       //final data = await OrganizationService.fetchOrganizations();
//       // dummyOrganizationList.assignAll(data); (if still using for mock)
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to load organizations');
//     }
//   }
//
//   Future<void> getAllOrganizations() async {
//     showLoader();
//     try {
//       final OrganizationResponse organizationResponse = await organizationService.getOrganizationList();
//       organizationList.value = organizationResponse.organizations;
//       AppLogger.log("Fetched ${organizationList.length} organizations successfully.");
//     } catch (e) {
//       AppLogger.logError("Error fetching organizations: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   Future<void> addOrganization(String name) async {
//     showLoader();
//     try {
//       final StandardOrganizationRequest createOrganizationRequest = StandardOrganizationRequest(organizationName: name);
//       final CreateOrganizationResponse createOrganizationResponse = await organizationService.createOrganization(createOrganizationRequest);
//
//       if (createOrganizationResponse.statusCode == 200 || createOrganizationResponse.statusCode == 201) {
//         AppLogger.log("Organization created successfully.");
//         await getAllOrganizations();
//         Get.back();
//         showSuccessSnackBar(message: createOrganizationResponse.message ?? "");
//       } else {
//         showErrorSnackBar(message: createOrganizationResponse.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Error creating organization: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   // void updateOrganization(int id, String newName) {
//   //   final index = dummyOrganizationList.indexWhere((org) => org.id == id);
//   //   if (index != -1) {
//   //     dummyOrganizationList[index] = DummyOrganization(id: id, name: newName);
//   //   }
//   // }
//
//   // Future<void> updateOrganization(String id, StandardOrganizationRequest data) async {
//   //   showLoader();
//   //
//   //   final request = StandardOrganizationRequest(organizationName: data.organizationName);
//   //
//   //   try {
//   //     final response = await organizationService.updateOrganizationById(id, request);
//   //
//   //     if (response?.success == true) {
//   //       // Update organizationList with the new updated data
//   //       final updatedOrg = response?.data?.result;
//   //       if (updatedOrg != null) {
//   //         int index = organizationList.indexWhere((org) => org.id == updatedOrg.id);
//   //         if (index != -1) {
//   //           organizationList[index] = OrganizationList(
//   //             id: updatedOrg.id,
//   //             organizationName: updatedOrg.organizationName,
//   //             createdAt: updatedOrg.createdAt,
//   //             updatedAt: updatedOrg.updatedAt,
//   //             branches: (updatedOrg.branches as List<dynamic>?)
//   //                 ?.map((e) => Branch.fromJson(e as Map<String, dynamic>))
//   //                 .toList() ??
//   //                 [],
//   //           );
//   //         }
//   //         await getAllOrganizations();
//   //       }
//   //       Get.back(); // Close dialog or form
//   //     } else {
//   //       showErrorSnackBar(message: response?.message ?? '');
//   //     }
//   //   } catch (e) {
//   //     AppLogger.logError("Error updating organization: $e");
//   //     showErrorSnackBar(message: e.toString());
//   //   } finally {
//   //     hideLoader();
//   //   }
//   // }
//
//   Future<void> updateOrganization(String id, StandardOrganizationRequest data) async {
//     showLoader();
//     try {
//       final StandardOrganizationRequest request = StandardOrganizationRequest(organizationName: data.organizationName);
//       final UpdateOrganizationResponse? updateOrganizationResponse = await organizationService.updateOrganizationById(id, request);
//
//       if (updateOrganizationResponse != null ) {
//         await getAllOrganizations();
//         Get.back();
//         showSuccessSnackBar(message: updateOrganizationResponse.message ?? 'Organization updated successfully');
//       } else {
//         showErrorSnackBar(message: updateOrganizationResponse?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Error updating organization: $e");
//       showErrorSnackBar(message: e.toString());
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//   Future<void> deleteOrganizationById(String id) async {
//     showLoader();
//     try {
//       final response = await organizationService.deleteOrganization(id);
//
//       if (response != null ) {
//         await getAllOrganizations(); // Refresh the list
//         Get.back(); // Close dialog
//         showSuccessSnackBar(message: response.message);
//       } else {
//         showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
//       }
//     } catch (e) {
//       AppLogger.logError("Delete organization error: $e");
//       showErrorSnackBar(message: e.toString());
//     } finally {
//       hideLoader();
//     }
//   }
//
//   // ✅ Optional: Delete selected (bulk delete)
//   Future<void> deleteSelectedOrganization() async {
//     showLoader();
//     try {
//       for (var id in selectedIds) {
//         await organizationService.deleteOrganization(id.toString());
//       }
//       await getAllOrganizations();
//       showSuccessSnackBar(message: "Selected organizations deleted successfully.");
//     } catch (e) {
//       AppLogger.logError("Bulk delete error: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       selectedIds.clear();
//       hideLoader();
//     }
//   }
//
//   void toggleSelection(int id) {
//     selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
//   }
//
//   void toggleSelectAll(bool isSelected) {
//     if (isSelected) {
//       selectedIds.addAll(organizationList.map((e) => int.parse(e.id)));
//     } else {
//       selectedIds.clear();
//     }
//   }
// }

import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/organization_service.dart';
// ✅ Use the correct source of OrganizationResult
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

  // Future<void> getAllOrganizations() async {
  //   showLoader();
  //   try {
  //     final response = await organizationService.getOrganizationList();
  //
  //     final orgListJson = (response.data as Map<String, dynamic>)['organizations'] as List;
  //
  //     organizationList.value =
  //         orgListJson.map((e) => OrganizationResult.fromJson(e)).toList();
  //
  //   } catch (e) {
  //     AppLogger.logError("Error fetching organizations: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

//Pagination added here !!

  Future<void> getAllOrganizations({
    String search = '',
    bool isPagination = false,
  }) async {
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


      // if (isPagination) {
      //   organizationList.addAll(data.organizations);
      // } else {
      //   organizationList.assignAll(data.organizations);
      // }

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

//   Future<void> getAllOrganizations({String search = '',bool isPagination = false}) async {
//     //showLoader();
//     if (isPagination) {
//       if (isPaginationLoading.value  || currentPage > totalPages) {
//         return;
//       }
//     }
//     if (isPagination) {
//       isPaginationLoading.value = true;
//       update(); // notify UI if needed
//     } else {
//       isLoading.value = true;
//       currentPage = 1;
//       organizationList.clear();
//     }
//     try {
//       final response = await organizationService.getOrganizationList(search: search,page: currentPage, limit: 10);
//       final data = response.data;
//       //final newList = data.organizations;
//       totalPages = data.pagination.totalPages;
//       AppLogger.log("Page: $currentPage / Total Pages: $totalPages");
//
//       if (isPagination) {
//         organizationList.addAll(data.organizations);
//       } else {
//         organizationList.assignAll(data.organizations);
//       }
//
//       currentPage++;
//       if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
//         hasShownEndMessage = true;
//         Future.delayed(const Duration(milliseconds: 500), () {
//           showSuccessSnackBar(message: "No more organizations");
//         });
//       }
//
//
//     } catch (e) {
//       AppLogger.logError("Error fetching organizations: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       isLoading.value = false;
//       isPaginationLoading.value = false;
//       update();
//     }
//
//     // if (currentPage > totalPages) {
//     //   showErrorSnackBar(message: "No more organizations");
//     // }
//   }



  // Future<void> getAllOrganizations() async {
  //   showLoader();
  //   try {
  //     final response = await organizationService.getOrganizationList();
  //     final result = response.data?.result;
  //
  //     if (result != null) {
  //       organizationList.value = [result];
  //     } else {
  //       organizationList.clear();
  //     }
  //
  //     AppLogger.log("Fetched ${organizationList.length} organization(s).");
  //   } catch (e) {
  //     AppLogger.logError("Error fetching organizations: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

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
        showErrorSnackBar(message: response.message ?? AppString.defaultErrorMessage);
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
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error updating organization: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  // Future<void> deleteOrganizationById(String id) async {
  //   showLoader();
  //   try {
  //     final response = await organizationService.deleteOrganization(id);
  //
  //     if (response != null) {
  //       await getAllOrganizations();
  //       Get.back();
  //       showSuccessSnackBar(message: response.message);
  //     } else {
  //       showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Delete organization error: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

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
    //scrollController.removeListener(addListener );
    scrollController.dispose();
    super.onClose();
  }
  //
  // List<OrganizationResult> applyFrontendFilters(List<OrganizationResult> originalList) {
  //   return originalList.where((org) {
  //     final created = DateTime.tryParse(org.createdAt ?? '');
  //     final selected = DateTime.tryParse(org.selectedDate ?? '');
  //     //final updated = DateTime.tryParse(org.updatedAt ?? '');
  //
  //     final fromCreated = createdFrom.value.isEmpty ? null : DateTime.tryParse(createdFrom.value);
  //     final toCreated = createdTo.value.isEmpty ? null : DateTime.tryParse(createdTo.value);
  //     final toSelected = selectedDate.value.isEmpty ? null : DateTime.tryParse(selectedDate.value);
  //     // final fromUpdated = updatedFrom.value.isEmpty ? null : DateTime.tryParse(updatedFrom.value);
  //     // final toUpdated = updatedTo.value.isEmpty ? null : DateTime.tryParse(updatedTo.value);
  //
  //     final isCreatedMatch = (fromCreated == null || (created != null && created.isAfter(fromCreated.subtract(const Duration(days: 1)))))
  //         && (toCreated == null || (created != null && created.isBefore(toCreated.add(const Duration(days: 1)))));
  //
  //     final isSelectedMatch = (selected == null || (toSelected != null && toSelected.isAfter(selected.subtract(const Duration(days: 1)))))
  //         && (selected == null || (toSelected != null && toSelected.isBefore(selected.add(const Duration(days: 1)))));
  //
  //     // final isUpdatedMatch = (fromUpdated == null || (updated != null && updated.isAfter(fromUpdated.subtract(const Duration(days: 1)))))
  //     //     && (toUpdated == null || (updated != null && updated.isBefore(toUpdated.add(const Duration(days: 1)))));
  //
  //     return isCreatedMatch && isSelectedMatch;
  //   }).toList();
  // }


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


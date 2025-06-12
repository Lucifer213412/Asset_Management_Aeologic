// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/app_logger.dart';
// import 'package:assest_managment/data/service/organization_service.dart';
// import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
// import 'package:assest_managment/domain/model/organization/create_organization/standard_organizaton_request_model.dart';
// import 'package:assest_managment/domain/model/organization/organization_model.dart';
// import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
// import 'package:get/get.dart';
//
//
// class OrganizationController extends BaseController {
//   final OrganizationService organizationService = OrganizationService();
//    var dummyOrganizationList = <DummyOrganization>[].obs;
//    var organizationList = <OrganizationList>[].obs;
//
//   var selectedIds = <int>{}.obs;
//   //var isLoading = false.obs;
//
//   @override
//   void onInit() {
//     fetchData();
//     getAllOrganizations();
//     super.onInit();
//   }
//
//
//   Future<void> fetchData() async {
//     try {
//     //  isLoading.value = true;
//       final data = await OrganizationService.fetchOrganizations();
//     //  dummyOrganizationList.assignAll(data);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to load organizations');
//     } finally {
//   //    isLoading.value = false;
//     }
//   }
//   Future<void> getAllOrganizations() async {
//     showLoader();
//     try {
//       // Fetch user list from the service
//       final OrganizationResponse organizationResponse = await organizationService.getOrganizationList();
//
//       // Update observable list
//       organizationList.value = organizationResponse.organizations;
//
//       AppLogger.log("Fetched ${organizationList.length} organizations successfully.");
//     } catch (e) {
//       AppLogger.logError("Error fetching organizations: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//
//
//   Future<void> addOrganization(String name) async {
//     showLoader();
//     try {
//       // Fetch user list from the service
//       final CreateOrganizationRequest createOrganizationRequest = CreateOrganizationRequest(organizationName: name);
//       final CreateOrganizationResponse createOrganizationResponse = await organizationService.createOrganization(createOrganizationRequest);
//
//       // Update observable list
//       if (createOrganizationResponse.statusCode == 200 || createOrganizationResponse.statusCode == 201) {
//         AppLogger.log("Fetched ${organizationList.length} organizations successfully.");
//         await getAllOrganizations(); // Refresh list
//         Get.back();
//         showSuccessSnackBar(message: createOrganizationResponse.message ?? "");
//       } else {
//         showErrorSnackBar(message: createOrganizationResponse.message ?? AppString.defaultErrorMessage);
//       }
//
//       } catch (e) {
//       AppLogger.logError("Error fetching organizations: $e");
//       showErrorSnackBar(message: AppString.defaultErrorMessage);
//     } finally {
//       hideLoader();
//     }
//   }
//
//   void updateOrganization(int id, String newName) {
//     final index = dummyOrganizationList.indexWhere((org) => org.id == id);
//     if (index != -1) {
//       dummyOrganizationList[index] = DummyOrganization(id: id, name: newName);
//     }
//   }
//
//
//
//   Future<void> deleteOrganizationById(int id, ) async {
//     dummyOrganizationList.removeWhere((org) => org.id == id);
//     selectedIds.remove(id);
//     selectedIds.clear();
//   }
//
//   Future<void> deleteSelectedOrganization() async {
//     dummyOrganizationList.removeWhere((org) => selectedIds.contains(org.id));
//     selectedIds.clear();
//   }
//   void toggleSelection(int id) {
//     selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
//   }
//
//   void toggleSelectAll(bool isSelected) {
//     if (isSelected) {
//       selectedIds.addAll(dummyOrganizationList.map((e) => e.id));
//     } else {
//       selectedIds.clear();
//     }
//
//
//   }
// }
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/organization_service.dart';
import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/domain/model/organization/update_organization/update_organization_by_id_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:get/get.dart';

class OrganizationController extends BaseController {
  final OrganizationService organizationService = OrganizationService();
  var dummyOrganizationList = <DummyOrganization>[].obs;
  var organizationList = <OrganizationList>[].obs;
  var selectedIds = <int>{}.obs;

  @override
  void onInit() {
    fetchData();
    getAllOrganizations();
    super.onInit();
  }

  Future<void> fetchData() async {
    try {
      //final data = await OrganizationService.fetchOrganizations();
      // dummyOrganizationList.assignAll(data); (if still using for mock)
    } catch (e) {
      Get.snackbar('Error', 'Failed to load organizations');
    }
  }

  Future<void> getAllOrganizations() async {
    showLoader();
    try {
      final OrganizationResponse organizationResponse = await organizationService.getOrganizationList();
      organizationList.value = organizationResponse.organizations;
      AppLogger.log("Fetched ${organizationList.length} organizations successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching organizations: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  Future<void> addOrganization(String name) async {
    showLoader();
    try {
      final StandardOrganizationRequest createOrganizationRequest = StandardOrganizationRequest(organizationName: name);
      final CreateOrganizationResponse createOrganizationResponse = await organizationService.createOrganization(createOrganizationRequest);

      if (createOrganizationResponse.statusCode == 200 || createOrganizationResponse.statusCode == 201) {
        AppLogger.log("Organization created successfully.");
        await getAllOrganizations();
        Get.back();
        showSuccessSnackBar(message: createOrganizationResponse.message ?? "");
      } else {
        showErrorSnackBar(message: createOrganizationResponse.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error creating organization: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  // void updateOrganization(int id, String newName) {
  //   final index = dummyOrganizationList.indexWhere((org) => org.id == id);
  //   if (index != -1) {
  //     dummyOrganizationList[index] = DummyOrganization(id: id, name: newName);
  //   }
  // }

  // Future<void> updateOrganization(String id, StandardOrganizationRequest data) async {
  //   showLoader();
  //
  //   final request = StandardOrganizationRequest(organizationName: data.organizationName);
  //
  //   try {
  //     final response = await organizationService.updateOrganizationById(id, request);
  //
  //     if (response?.success == true) {
  //       // Update organizationList with the new updated data
  //       final updatedOrg = response?.data?.result;
  //       if (updatedOrg != null) {
  //         int index = organizationList.indexWhere((org) => org.id == updatedOrg.id);
  //         if (index != -1) {
  //           organizationList[index] = OrganizationList(
  //             id: updatedOrg.id,
  //             organizationName: updatedOrg.organizationName,
  //             createdAt: updatedOrg.createdAt,
  //             updatedAt: updatedOrg.updatedAt,
  //             branches: (updatedOrg.branches as List<dynamic>?)
  //                 ?.map((e) => Branch.fromJson(e as Map<String, dynamic>))
  //                 .toList() ??
  //                 [],
  //           );
  //         }
  //         await getAllOrganizations();
  //       }
  //       Get.back(); // Close dialog or form
  //     } else {
  //       showErrorSnackBar(message: response?.message ?? '');
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error updating organization: $e");
  //     showErrorSnackBar(message: e.toString());
  //   } finally {
  //     hideLoader();
  //   }
  // }

  Future<void> updateOrganization(String id, StandardOrganizationRequest data) async {
    showLoader();
    try {
      final StandardOrganizationRequest request = StandardOrganizationRequest(organizationName: data.organizationName);
      final UpdateOrganizationResponse? updateOrganizationResponse = await organizationService.updateOrganizationById(id, request);

      if (updateOrganizationResponse != null ) {
        await getAllOrganizations();
        Get.back();
        showSuccessSnackBar(message: updateOrganizationResponse.message ?? 'Organization updated successfully');
      } else {
        showErrorSnackBar(message: updateOrganizationResponse?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Error updating organization: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }


  Future<void> deleteOrganizationById(String id) async {
    showLoader();
    try {
      final response = await organizationService.deleteOrganization(id);

      if (response != null ) {
        await getAllOrganizations(); // Refresh the list
        Get.back(); // Close dialog
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete organization error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }

  // ✅ Optional: Delete selected (bulk delete)
  Future<void> deleteSelectedOrganization() async {
    showLoader();
    try {
      for (var id in selectedIds) {
        await organizationService.deleteOrganization(id.toString());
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

  void toggleSelection(int id) {
    selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  void toggleSelectAll(bool isSelected) {
    if (isSelected) {
      selectedIds.addAll(organizationList.map((e) => int.parse(e.id)));
    } else {
      selectedIds.clear();
    }
  }
}

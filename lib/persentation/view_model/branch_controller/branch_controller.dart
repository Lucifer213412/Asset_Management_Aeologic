import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/branch_service.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_response_model.dart' as model;
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_response_model.dart' as branch_response;
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';




// class BranchController extends GetxController {
//   var branchList = <Branch>[].obs;
//   var filteredBranchList = <Branch>[].obs;
//   var isLoading = false.obs;
//   var selectedIds = <int>{}.obs;
//
//   // Filters
//   Rxn<DateTime> startDate = Rxn<DateTime>();
//   Rxn<DateTime> endDate = Rxn<DateTime>();
//   Rxn<int> selectedOrgId = Rxn<int>();
//
//   @override
//   void onInit() {
//     fetchBranches();
//     super.onInit();
//   }
//
//   Future<void> fetchBranches({bool useFilters = false}) async {
//     isLoading.value = true;
//
//     final response = await BranchService.fetchBranches(
//       startDate: useFilters ? startDate.value : null,
//       endDate: useFilters ? endDate.value : null,
//       organizationId: useFilters ? selectedOrgId.value : null,
//     );
//
//     branchList.assignAll(response);
//     filterBranches(); // filter right away
//     isLoading.value = false;
//   }
//   void applyFilters() {
//     fetchBranches(useFilters: true);
//   }
//
//   void clearFilters() {
//     startDate.value = null;
//     endDate.value = null;
//     selectedOrgId.value = null;
//     fetchBranches();
//   }
//
//
//   void addBranch(String name, String location, int orgId) async {
//     isLoading.value = true;
//     final id = DateTime.now().millisecondsSinceEpoch;
//     final now = DateTime.now();
//     final branch = Branch(
//       id: id,
//       name: name,
//       location: location,
//       organizationId: orgId,
//       createdAt: now,
//       updatedAt: now,
//     );
//     await BranchService.saveBranch(branch);
//     branchList.add(branch);
//     isLoading.value = false;
//   }
//
//   void editBranch(int id, String name, String location) async {
//     isLoading.value = true;
//     final index = branchList.indexWhere((b) => b.id == id);
//     if (index != -1) {
//       final old = branchList[index];
//       final updated = Branch(
//         id: old.id,
//         name: name,
//         location: location,
//         organizationId: old.organizationId,
//         createdAt: old.createdAt,
//         updatedAt: DateTime.now(),
//       );
//       await BranchService.saveBranch(updated);
//       branchList[index] = updated;
//     }
//     isLoading.value = false;
//   }
//
//   void deleteBranch(int id) {
//     branchList.removeWhere((b) => b.id == id);
//     selectedIds.remove(id);
//   }
//
//   void deleteSelected() {
//     branchList.removeWhere((b) => selectedIds.contains(b.id));
//     selectedIds.clear();
//   }
//
//   void toggleSelection(int id) {
//     selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
//   }
//
//   void toggleSelectAll(bool selected) {
//     selected
//         ? selectedIds.addAll(branchList.map((e) => e.id))
//         : selectedIds.clear();
//   }
//
//   List<Branch> get filteredBranches {
//     return branchList.where((b) {
//       final matchesDate = (startDate.value == null || b.createdAt.isAfter(startDate.value!)) &&
//           (endDate.value == null || b.updatedAt.isBefore(endDate.value!));
//       final matchesOrg = selectedOrgId.value == null || b.organizationId == selectedOrgId.value;
//       return matchesDate && matchesOrg;
//     }).toList();
//   }
//
//   void filterBranches() {
//     if (selectedOrgId.value != null) {
//       filteredBranchList.value = branchList
//           .where((b) => b.organizationId == selectedOrgId.value)
//           .toList();
//     } else {
//       filteredBranchList.clear();
//     }
//   }
//
// }

// lib/modules/branch/controllers/branch_controller.dart


class BranchController extends BaseController {
  final BranchService branchService = BranchService();
  //var dummyBranchList = <DummyBranch>[].obs;
  RxList<Branch> branchList = <Branch>[].obs;
  //var branchList = <Branch>[].obs;

  //var isLoading = false.obs;
  //var selectedIds = <int>{}.obs;
  RxSet<String> selectedIds = <String>{}.obs;

  int currentPage = 1;
  int totalPages = 1;
  var isPaginationLoading = false.obs;
  bool hasShownEndMessage = false;
  RxBool hasMoreData = true.obs;
  ScrollController scrollController = ScrollController();

  final RxString createdFrom = ''.obs;
  final RxString createdTo = ''.obs;
  final RxString selectedDate = ''.obs;

  var isLoading = false.obs;
  final isAddButtonLoading = false.obs;

  final TextEditingController branchSearchController = TextEditingController();
  //var filteredBranchList = <Branch>[].obs;
  RxString branchNameFilter = ''.obs;

  var branchListByOrgId = <BranchByOrg>[].obs;



  // Filters
  Rxn<DateTime> startDate = Rxn<DateTime>();
  Rxn<DateTime> endDate = Rxn<DateTime>();
  Rxn<String> selectedOrgId = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
        getAllBranches(isPagination: true);
      }
    });
    getAllBranches();
  }

  // Future<void> fetchBranches({bool useFilters = false}) async {
  //   isLoading.value = true;
  //
  //   final response = await BranchService.fetchBranches(
  //     startDate: useFilters ? startDate.value : null,
  //     endDate: useFilters ? endDate.value : null,
  //     organizationId: useFilters ? int.parse(selectedOrgId.value ?? '') : null,
  //   );

  //  // dummyBranchList.assignAll(response);
  //   isLoading.value = false;
  // }

  // Future<void> getAllBranches() async {
  //   showLoader();
  //   try {
  //     // Fetch user list from the service
  //     final BranchResponse branchResponse = await branchService.getBranchesList();
  //
  //     // Update observable list
  //     branchList.value = branchResponse.data?.branches ?? [];
  //
  //     AppLogger.log("Fetched ${branchList.length} branches successfully.");
  //   } catch (e) {
  //     AppLogger.logError("Error fetching users: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

// Filter applied below
  // Future<void> getAllBranches({
  //   String search = '',
  //   bool isPagination = false,
  // }) async {
  //   if (isPagination) {
  //     if (isPaginationLoading.value || currentPage > totalPages) return;
  //     isPaginationLoading.value = true;
  //   } else {
  //     isLoading.value = true;
  //     currentPage = 1;
  //     branchList.clear();
  //   }
  //
  //   try {
  //     final response = await branchService.getBranchesList(
  //       search: search,
  //       page: currentPage,
  //       limit: 10,
  //       createdFrom: createdFrom.value,
  //       createdTo: createdTo.value,
  //       selectedDate: selectedDate.value,
  //     );
  //
  //     final data = response.data;
  //     totalPages = data?.pagination?.totalPages ?? 1;
  //
  //     final filtered = applyFrontendFilters(data?.branches ?? []);
  //
  //     if (isPagination) {
  //       branchList.addAll(filtered);
  //     } else {
  //       branchList.assignAll(filtered);
  //     }
  //
  //     currentPage++;
  //
  //     if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
  //       hasShownEndMessage = true;
  //       Future.delayed(const Duration(milliseconds: 500), () {
  //         showSuccessSnackBar(message: "No more branches");
  //       });
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error fetching branches: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     isLoading.value = false;
  //     isPaginationLoading.value = false;
  //     update();
  //   }
  // }


  Future<void> getAllBranches({String search = '',bool isPagination = false}) async {
    if (isPagination) {
      if (isPaginationLoading.value || currentPage > totalPages) {
        return;
      }
    }

    if (isPagination){
      isPaginationLoading.value = true;
      update();
    }
    else {
      isLoading.value = true;
      currentPage = 1;
      branchList.clear();
    }

    try {
      final BranchResponse branchResponse = await branchService.getBranchesList(search: search,page: currentPage, limit: 10);
      totalPages = branchResponse.data?.pagination?.totalPages ?? 1;
      AppLogger.log("Page: $currentPage / Total Pages: $totalPages");


      final filtered = applyFrontendFilters(branchResponse.data?.branches ?? []);


      if (isPagination) {
        branchList.addAll(filtered);
      } else {
        branchList.assignAll(filtered);
      }

      currentPage++;
      if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
        hasShownEndMessage = true;
        // Future.delayed(const Duration(milliseconds: 500), () {
        //   showSuccessSnackBar(message: "No more branches");
        // });
      }
    } catch (e) {
      AppLogger.logError("Error fetching branches: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }

  // void applyFilters() {
  //   fetchBranches(useFilters: true);
  // }

  // void applyFilters() {
  //   final DateTime? start = startDate.value;
  //   final DateTime? end = endDate.value;
  //   final String? orgId = selectedOrgId.value;
  //
  //   final result = branchList.where((branch) {
  //     final matchesOrg = orgId == null || branch.company?.id == orgId;
  //
  //     final created = branch.createdAt;
  //     final matchesStart = start == null || (created != null && created.isAfter(start.subtract(const Duration(days: 1))));
  //     final matchesEnd = end == null || (created != null && created.isBefore(end.add(const Duration(days: 1))));
  //
  //     return matchesOrg && matchesStart && matchesEnd;
  //   }).toList();
  //
  //   filteredBranchList.assignAll(result);
  // }

  // void applyFilters() {
  //   final DateTime? start = startDate.value;
  //   final DateTime? end = endDate.value;
  //   final String? orgId = selectedOrgId.value;
  //   final String nameFilter = branchNameFilter.value.toLowerCase(); // ✅ name filter
  //
  //   final result = branchList.where((branch) {
  //     final matchesOrg = orgId == null || orgId.isEmpty || branch.company?.id == orgId;
  //
  //     final created = branch.createdAt;
  //     final matchesStart = start == null || (created != null && created.isAfter(start.subtract(const Duration(days: 1))));
  //     final matchesEnd = end == null || (created != null && created.isBefore(end.add(const Duration(days: 1))));
  //
  //     // ✅ check branch name filter
  //     final matchesName = nameFilter.isEmpty ||
  //         (branch.branchName != null && branch.branchName!.toLowerCase().contains(nameFilter));
  //
  //     return matchesOrg && matchesStart && matchesEnd && matchesName;
  //   }).toList();
  //
  //   filteredBranchList.assignAll(result);
  // }


  // void clearFilters() {
  //   startDate.value = null;
  //   endDate.value = null;
  //   selectedOrgId.value = null;
  //   fetchBranches();
  // }

  // void clearFilters() {
  //   startDate.value = null;
  //   endDate.value = null;
  //   selectedOrgId.value = null;
  //   filteredBranchList.assignAll(branchList);
  // }

  // List<DummyBranch> get filteredBranches {
  //   return dummyBranchList.where((b) {
  //     final matchesDate = (startDate.value == null || b.createdAt.isAfter(startDate.value!)) &&
  //         (endDate.value == null || b.updatedAt.isBefore(endDate.value!));
  //     final matchesOrg = selectedOrgId.value == null || b.organizationId == selectedOrgId.value;
  //     return matchesDate && matchesOrg;
  //   }).toList();
  // }

  void addBranch(String name, String state, String city, String orgId) async {
    isLoading.value = true;
    showLoader();
    try {
      final CreateBranchRequestModel createBranchRequestModel = CreateBranchRequestModel(branchName: name, state: state, city: city, companyId: orgId);
      final model.CreateBranchResponse? response = await branchService.createBranch(createBranchRequestModel);
      if (response != null) {
        await getAllBranches(); // Refresh list
        Get.back();
        showSuccessSnackBar(message: response.message ?? "");
      } else {
        showErrorSnackBar(message: response?.message ?? "");
      }
    } catch (e) {
      AppLogger.logError("Create branch error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
      isLoading.value = false;
    }
    // final branch = DummyBranch(
    //   id: id,
    //   name: name,
    //   location: location,
    //   organizationId: int.parse(orgId),
    //   createdAt: now,
    //   updatedAt: now,
    // );
    // await BranchService.saveBranch(branch);
    // dummyBranchList.add(branch);
    // showSuccessSnackBar( message: AppString.branchAddSuccessfully);
    // isLoading.value = false;
  }

  // void editBranch(int id, String name, String location) async {
  //   isLoading.value = true;
  //   final index = dummyBranchList.indexWhere((b) => b.id == id);
  //   if (index != -1) {
  //     final old = dummyBranchList[index];
  //     final updated = DummyBranch(
  //       id: old.id,
  //       name: name,
  //       location: location,
  //       organizationId: old.organizationId,
  //       createdAt: old.createdAt,
  //       updatedAt: DateTime.now(),
  //     );
  //     await BranchService.saveBranch(updated);
  //     dummyBranchList[index] = updated;
  //     showSuccessSnackBar( message: AppString.branchEditSuccessfully);
  //
  //   }
  //   // if (index != -1) {
  //   //   final old = branchList[index];
  //   //   final updated = old.copyWith(
  //   //     name: name,
  //   //     location: location,
  //   //     updatedAt: DateTime.now(),
  //   //   );
  //   //   await BranchService.saveBranch(updated);
  //   //   branchList[index] = updated;
  //   // }
  //   isLoading.value = false;
  // }

  Future<void> updateBranch(String id, UpdateBranchRequest data) async {
    showLoader();
    try {
      final response = await branchService.updateBranchById(id, data);

      if (response != null) {
        await getAllBranches(); // Refresh list
        Get.back(); // Close modal
        showSuccessSnackBar(message: response.message ?? "Branch updated successfully");
      } else {
        showErrorSnackBar(
          message: response?.message ?? AppString.defaultErrorMessage,
        );
      }
    } catch (e) {
      AppLogger.logError("Error updating branch: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }


  // Future<void> updateBranch(String id, UpdateBranchRequest data) async {
  //   showLoader();
  //   try {
  //     final UpdateBranchRequest request = UpdateBranchRequest(
  //       branchName: data.branchName,
  //       state: data.state,
  //       city: data.city,
  //       //branchLocation: data.branchLocation,
  //     );
  //
  //     final branch_response.UpdateBranchResponse? updateBranchResponse = await branchService.updateBranchById(id, request);
  //
  //     if (updateBranchResponse != null) {
  //       await getAllBranches();
  //       Get.back();
  //       showSuccessSnackBar(message: updateBranchResponse.message);
  //     } else {
  //       showErrorSnackBar(
  //         message: updateBranchResponse?.message ?? AppString.defaultErrorMessage,
  //       );
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Error updating branch: $e");
  //     showErrorSnackBar(message: e.toString());
  //   } finally {
  //     hideLoader();
  //   }
  // }


  // void deleteBranch(int id) {
  //   branchList.removeWhere((b) => b.id == id);
  //   selectedIds.remove(id);
  // }
  //
  // void deleteSelected() {
  //   branchList.removeWhere((b) => selectedIds.contains(b.id));
  //   selectedIds.clear();
  // }

  Future<void> deleteBranchById(String branchId) async {
    showLoader();
    try {
      final response = await branchService.deleteBranch(branchId);

      if (response != null) {
        Get.back();
        await getAllBranches(); // Refresh list
        // Get.back(); // Close modal/dialog
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete branch error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }


  // Future<void> deleteSelectedBranches() async {
  //   dummyBranchList.removeWhere((b) => selectedIds.contains(b.id));
  //   selectedIds.clear();
  // }


  // void confirmDeleteBranch(Branch branch) {
  //   Get.defaultDialog(
  //     title: "Delete Branch",
  //     content: Text("Are you sure you want to delete '${branch.name}'?"),
  //     textCancel: "Cancel",
  //     textConfirm: "Delete",
  //     confirmTextColor: Colors.white,
  //     onConfirm: () {
  //       deleteBranch(branch.id);
  //       Get.back();
  //     },
  //   );
  // }
  //
  // void confirmDeleteSelected() {
  //   Get.defaultDialog(
  //     title: "Delete Selected",
  //     content: const Text("Are you sure you want to delete selected branches?"),
  //     textCancel: "Cancel",
  //     textConfirm: "Delete All",
  //     confirmTextColor: Colors.white,
  //     onConfirm: () {
  //       deleteSelected();
  //       Get.back();
  //     },
  //   );
  // }


  // void toggleSelectAll(bool selected) {
  //   selected ? selectedIds.addAll(filteredBranches.map((e) => e.id)) : selectedIds.clear();
  // }

  // Future<void> getBranchListByOrgID(String orgId) async {
  //   showLoader();
  //   try {
  //     // Fetch user list from the service
  //     final BranchResponseByOrgId branchResponse = await branchService.getBranchListByOrgID(orgId);
  //
  //     // Update observable list
  //     branchListByOrgId.value = branchResponse.data?.branches ?? [];
  //
  //     AppLogger.log("Fetched ${branchListByOrgId.length} branches successfully.");
  //   } catch (e) {
  //     AppLogger.logError("Error fetching users: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     hideLoader();
  //   }
  // }

  Future<void> getBranchListByOrgID(
      String orgId, {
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
      branchListByOrgId.clear();
      hasShownEndMessage = false;
    }

    try {
      final BranchResponseByOrgId branchResponse = await branchService.getBranchListByOrgID(
        orgId,
        search: search,
        page: currentPage,
        limit: 4,
      );

      totalPages = branchResponse.data?.pagination?.totalPages ?? 1;
      AppLogger.log("Page: $currentPage / Total Pages: $totalPages");

      final List<Object> branches = branchResponse.data?.branches ?? [];

      if (isPagination) {
        branchListByOrgId.addAll(branches.whereType<BranchByOrg>());
      } else {
        branchListByOrgId.assignAll(branches.whereType<BranchByOrg>());
      }

      currentPage++;
      if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
        hasShownEndMessage = true;
        Future.delayed(const Duration(milliseconds: 500), () {
          showSuccessSnackBar(message: "No more branches");
        });
      }

      AppLogger.log("Fetched ${branches.length} branches successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching branches by Org ID: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }


  // Future<void> getBranchListByOrgID(String orgId, {bool isPagination = false}) async {
  //   if (isPagination) {
  //     if (isPaginationLoading.value || currentPage > totalPages) {
  //       return;
  //     }
  //   }
  //
  //   if (isPagination) {
  //     isPaginationLoading.value = true;
  //     update();
  //   } else {
  //     isLoading.value = true;
  //     currentPage = 1;
  //     branchListByOrgId.clear();
  //     hasShownEndMessage = false;
  //   }
  //
  //   try {
  //     final BranchResponseByOrgId branchResponse = await branchService.getBranchListByOrgID(
  //       orgId,
  //       page: currentPage,
  //       limit: 4,
  //     );
  //
  //     totalPages = branchResponse.data?.pagination?.totalPages ?? 1;
  //     AppLogger.log("Page: $currentPage / Total Pages: $totalPages");
  //
  //     final List<Object> branches = branchResponse.data?.branches ?? [];
  //
  //     if (isPagination) {
  //       branchListByOrgId.addAll(branches.whereType<BranchByOrg>());
  //     } else {
  //       branchListByOrgId.assignAll(branches.whereType<BranchByOrg>());
  //     }
  //
  //     currentPage++;
  //     if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
  //       hasShownEndMessage = true;
  //       Future.delayed(const Duration(milliseconds: 500), () {
  //         showSuccessSnackBar(message: "No more branches");
  //       });
  //     }
  //
  //     AppLogger.log("Fetched ${branches.length} branches successfully.");
  //   } catch (e) {
  //     AppLogger.logError("Error fetching branches by Org ID: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   } finally {
  //     isLoading.value = false;
  //     isPaginationLoading.value = false;
  //     update();
  //   }
  // }


  void toggleSelection(bool isSelected) {
    if (isSelected) {
      selectedIds.addAll(branchList.map((e) => e.id!).toList());
    } else {
      selectedIds.clear();
    }
    //selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  List<Branch> applyFrontendFilters(List<Branch> originalList) {
    return originalList.where((branch) {
      final created = branch.createdAt;
      //final created = DateTime.tryParse(branch.createdAt as String);
      final fromCreated = createdFrom.value.isEmpty ? null : DateTime.tryParse(createdFrom.value);
      final toCreated = createdTo.value.isEmpty ? null : DateTime.tryParse(createdTo.value);
      final selected = selectedDate.value.isEmpty ? null : DateTime.tryParse(selectedDate.value);

      final isCreatedMatch = (fromCreated == null || (created != null && !created.isBefore(fromCreated))) &&
          (toCreated == null || (created != null && !created.isAfter(toCreated)));

      final isSelectedMatch = selected == null || (created != null &&
          created.year == selected.year &&
          created.month == selected.month &&
          created.day == selected.day);

      return isCreatedMatch && isSelectedMatch;
    }).toList();
  }


// @override
  // void onClose() {
  //   // branchSearchController.dispose();
  //   scrollController.dispose();
  //   super.onClose();
  // }

}

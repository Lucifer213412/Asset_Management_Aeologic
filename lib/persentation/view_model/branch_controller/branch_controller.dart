import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/branch_service.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_response_model.dart' as model;
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_request_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';


class BranchController extends BaseController {
  final BranchService branchService = BranchService();
  RxList<Branch> branchList = <Branch>[].obs;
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
  RxString branchNameFilter = ''.obs;

  var branchListByOrgId = <BranchByOrg>[].obs;

  final lastFetchedBranchPage = <BranchByOrg>[].obs;



  RxBool isPaginating = false.obs;
  RxBool hasMoreBranches = true.obs;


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

  void addBranch(String name, String state, String city, String orgId) async {
    isLoading.value = true;
    showLoader();
    try {
      final CreateBranchRequestModel createBranchRequestModel = CreateBranchRequestModel(branchName: name, state: state, city: city, companyId: orgId);
      final model.CreateBranchResponse? response = await branchService.createBranch(createBranchRequestModel);
      if (response?.status == 201 || response?.status == 200) {
        await getAllBranches(); // Refresh list
        Get.back();
        showSuccessSnackBar(message: response?.message ?? "");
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
  }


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




  Future<void> loadMoreBranchesForDropdown(String orgId) async {
    if (isPaginating.value || !hasMoreBranches.value) return;

    isPaginating.value = true;

    await getBranchListByOrgID(
      orgId,
      isPagination: true,
      page: currentPage,
    );

    if (currentPage > totalPages) {
      hasMoreBranches.value = false;
    }

    isPaginating.value = false;
  }


  Future<List<BranchByOrg>> getBranchListByOrgID(
      String orgId, {
        String search = '',
        bool isPagination = false,
        int page = 1,
        int limit = 10,
      }) async
  {
    try {
      if (isPagination && (isPaginationLoading.value || page > totalPages)) {
        return [];
      }

      if (isPagination) {
        isPaginationLoading.value = true;
      } else {
        isLoading.value = true;
        currentPage = page;
        totalPages = 1;
        branchListByOrgId.clear();
        hasShownEndMessage = false;
      }

      final BranchResponseByOrgId branchResponse =
      await branchService.getBranchListByOrgID(
        orgId,
        search: search,
        page: page,
        limit: limit,
      );

      final List<BranchByOrg> fetchedBranches =
      (branchResponse.data?.branches ?? []).whereType<BranchByOrg>().toList();

      totalPages = branchResponse.data?.pagination?.totalPages ?? 1;
      currentPage = page + 1;

      if (isPagination) {
        final newUniqueBranches = fetchedBranches.where(
              (newItem) => !branchListByOrgId.any((existing) => existing.id == newItem.id),
        );
        branchListByOrgId.addAll(newUniqueBranches);
      } else {
        branchListByOrgId.assignAll(fetchedBranches);
      }

      if (page >= totalPages) hasMoreBranches.value = false;

      return fetchedBranches;
    } catch (e) {
      AppLogger.logError("Error fetching branches: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return [];
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }

  // Future<void> getBranchListByOrgID(
  //     String orgId, {
  //       String search = '',
  //       bool isPagination = false,
  //       int page = 1,
  //       int limit = 10,
  //     }) async
  // {
  //   if (isPagination && (isPaginationLoading.value || currentPage > totalPages)) {
  //     return;
  //   }
  //
  //   if (isPagination) {
  //     isPaginationLoading.value = true;
  //     update();
  //   } else {
  //     isLoading.value = true;
  //     currentPage = page; // <-- Use incoming page
  //     branchListByOrgId.clear();
  //     hasShownEndMessage = false;
  //   }
  //
  //   try {
  //     final BranchResponseByOrgId branchResponse = await branchService.getBranchListByOrgID(
  //       orgId,
  //       search: search,
  //       page: page,
  //       limit: limit,
  //     );
  //
  //     totalPages = branchResponse.data?.pagination?.totalPages ?? 1;
  //     AppLogger.log("Page: $page / Total Pages: $totalPages");
  //
  //     final List<Object> branches = branchResponse.data?.branches ?? [];
  //
  //     if (isPagination) {
  //       branchListByOrgId.addAll(branches.whereType<BranchByOrg>());
  //     } else {
  //       branchListByOrgId.assignAll(branches.whereType<BranchByOrg>());
  //     }
  //
  //     currentPage = page + 1;
  //
  //     if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
  //       hasShownEndMessage = true;
  //       // Future.delayed(const Duration(milliseconds: 500), () {
  //       //   showSuccessSnackBar(message: "No more branches");
  //       // });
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
  }

  List<Branch> applyFrontendFilters(List<Branch> originalList) {
    return originalList.where((branch) {
      final created = branch.createdAt;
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

  void resetPaginationState() {
    currentPage = 1;
    hasMoreBranches.value = true;
  }

}

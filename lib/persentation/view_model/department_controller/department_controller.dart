import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/data/service/deparment_service.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_request_model.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_response_model.dart' as dep_response;
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart' as department;
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_response_model.dart' as update_department_res;
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';


class DepartmentController extends BaseController {
  final AppRepository appRepository = AppRepository();
  final DepartmentService departmentService = DepartmentService();

  var dummyDepartmentList = <Department>[].obs;
    var departmentList = <DepartmentData>[].obs;
    var departmentListByBranchId = Rxn<department.DepartmentResponseByBranchID>();
  var selectedIds = <int>{}.obs;

  final RxString createdFrom = ''.obs;
  final RxString createdTo = ''.obs;
  final RxString selectedDate = ''.obs;

  final TextEditingController departmentSearchController = TextEditingController();
  RxString departmentNameFilter = ''.obs;

  Rxn<DateTime> startDate = Rxn<DateTime>();
  Rxn<DateTime> endDate = Rxn<DateTime>();
  Rxn<int> selectedOrgId = Rxn<int>();
  Rxn<int> selectedBranchId = Rxn<int>();

  var isLoading = false.obs;
  var isPaginationLoading = false.obs;
  ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  bool hasShownEndMessage = false;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
        fetchDepartment(isPagination: true);
      }
    });
    fetchDepartment();
  }
  Future<void> fetchDepartments({bool useFilters = false}) async {
    final response = await DepartmentService.fetchDepartment(
      branchId: useFilters ? selectedBranchId.value : null,
    );
    dummyDepartmentList.assignAll(response);
  }

  Future<void> fetchDepartment({String search = '',bool isPagination = false}) async {
    if (isPagination) {
      if (isPaginationLoading.value || currentPage > totalPages) return;
      isPaginationLoading.value = true;
      update();
    } else {
      isLoading.value = true;
      currentPage = 1;
      departmentList.clear();
    }

    try {

      final response = await departmentService.getDepartmentList(
        search: search,
        page: currentPage,
        limit: 10,
        createdFrom: createdFrom.value.isNotEmpty ? createdFrom.value : null,
        createdTo: createdTo.value.isNotEmpty ? createdTo.value : null,
        selectedDate: selectedDate.value.isNotEmpty ? selectedDate.value : null,
      );

      totalPages = response.data?.pagination?.totalPages ?? 1;
      if (isPagination) {
        departmentList.addAll(response.data?.departments ?? []);
      } else {
        departmentList.assignAll(response.data?.departments ?? []);
      }

      currentPage++;
      if (currentPage > totalPages && isPagination && !hasShownEndMessage) {
        hasShownEndMessage = true;
        // Future.delayed(const Duration(milliseconds: 500), () {
        //   showSuccessSnackBar(message: "No more departments");
        // });
      }
    } catch (e) {
      AppLogger.logError("Error fetching departments: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
      update();
    }
  }

  void clearFilters() {
    startDate.value = null;
    endDate.value = null;
    selectedOrgId.value = null;
    selectedBranchId.value = null;
    fetchDepartments();
  }

  Future<void> addDepartment(String name, String branchId) async {
    isLoading.value = true;
    showLoader();
    Get.back();
    try {
      final CreateDepartmentRequest createDepartmentRequest = CreateDepartmentRequest(departmentName: name, branchId: branchId.toString());
      final dep_response.CreateDepartmentResponse? response = await departmentService.createDepartment(createDepartmentRequest);
      if (response?.status == 201 || response?.status == 200 ) {
        await fetchDepartment();
        showSuccessSnackBar(message: response?.message ?? '');
      } else {
        showErrorSnackBar(message: response?.message ?? "");
      }
    } catch (e) {
      AppLogger.logError("Create branch error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
      //showSuccessSnackBar(message: "Department Created Successfully ");
    }
    isLoading.value = false;
  }

  Future<void> updateDepartment(String id, UpdateDepartmentRequest data) async {
    showLoader();
    Get.back();
    try {
      final UpdateDepartmentRequest request = UpdateDepartmentRequest(
        departmentName: data.departmentName,
      );

      final update_department_res.UpdateDepartmentResponse? updateDepartmentResponse = await departmentService.
      updateDepartmentById(id, request);

      if (updateDepartmentResponse?.status == 200 || updateDepartmentResponse?.status == 201) {
        await fetchDepartment();
        showSuccessSnackBar(message:  "Department updated successfully");
      } else {
        showErrorSnackBar(
          message: updateDepartmentResponse?.message ?? AppString.defaultErrorMessage,
        );
      }
    } catch (e) {
      AppLogger.logError("Error updating department: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }


  Future<void> deleteDepartment(String departmentId) async {
    showLoader();
    try {
      final response = await departmentService.deleteDepartment(departmentId);

      if (response != null) {
        await fetchDepartment();
        Get.back();
        showSuccessSnackBar(message: response.message);
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Delete department error: $e");
      showErrorSnackBar(message: e.toString());
    } finally {
      hideLoader();
    }
  }


  void deleteSelected() {
    dummyDepartmentList.removeWhere((d) => selectedIds.contains(d.id));
    selectedIds.clear();
  }

  void toggleSelection(int id) {
    selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  void toggleSelectAll(bool selected) {
    selected
        ? selectedIds.addAll(dummyDepartmentList.map((e) => e.id))
        : selectedIds.clear();
  }
}
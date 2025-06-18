import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/data/service/deparment_service.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_request_model.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_response_model.dart' as depResponse;
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart' as department;
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_response_model.dart' as updateDepartmentRes;
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:get/get.dart';


class DepartmentController extends BaseController {
  final AppRepository appRepository = AppRepository();
  final DepartmentService departmentService = DepartmentService();

  var dummyDepartmentList = <Department>[].obs;
    var departmentList = <DepartmentData>[].obs;
    var departmentListByBranchId = Rxn<department.DepartmentResponseByBranchID>();
  //var departmentListByBranchId = <DepartmentsByBranch>[].obs;
 // final userList = <UserListModel>[].obs;

  //var isLoading = false.obs;
  var selectedIds = <int>{}.obs;

  // Filters
  Rxn<DateTime> startDate = Rxn<DateTime>();
  Rxn<DateTime> endDate = Rxn<DateTime>();
  Rxn<int> selectedOrgId = Rxn<int>();
  Rxn<int> selectedBranchId = Rxn<int>();

  @override
  void onInit() {
    fetchDepartments();
    fetchDepartment();
    //fetchDepartmentByBranchId("123");
    super.onInit();
  }
  Future<void> fetchDepartments({bool useFilters = false}) async {
   // isLoading.value = true;
    final response = await DepartmentService.fetchDepartment(
     // startDate: useFilters ? startDate.value : null,
     // endDate: useFilters ? endDate.value : null,
    //  organizationId: useFilters ? selectedOrgId.value : null,
      branchId: useFilters ? selectedBranchId.value : null,
    );
    dummyDepartmentList.assignAll(response);
  //  isLoading.value = false;
  }
  Future<void> fetchDepartment() async {
    showLoader();
    try {
      // Fetch user list from the service
      final DepartmentResponse department = await departmentService.getDepartmentList();

      // Update observable list
      departmentList.value = department.data?.departments ?? [];

      AppLogger.log("Fetched ${departmentList.length} departments successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching departments: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }


  void applyFilters() => fetchDepartments(useFilters: true);

  void clearFilters() {
    startDate.value = null;
    endDate.value = null;
    selectedOrgId.value = null;
    selectedBranchId.value = null;
    fetchDepartments();
  }

  Future<void> addDepartment(String name, String branchId) async {
    isLoading.value = true;
    //final now = DateTime.now();
    showLoader();
    try {
      final CreateDepartmentRequest createDepartmentRequest = CreateDepartmentRequest(departmentName: name, branchId: branchId.toString());
      final depResponse.CreateDepartmentResponse? response = await departmentService.createDepartment(createDepartmentRequest);
      if (response != null) {
        fetchDepartment(); // Refresh list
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
    }
    // final newDepartment = Department(
    //   id: now.millisecondsSinceEpoch,
    //   name: name,
    //   branchId: branchId,
    // //  createdAt: now,
    //  // updatedAt: now,
    // );
    // await DepartmentService.saveDepartment(newDepartment);
    // dummyDepartmentList.add(newDepartment);
    isLoading.value = false;
  }

  Future<void> updateDepartment(String id, UpdateDepartmentRequest data) async {
    showLoader();
    try {
      final UpdateDepartmentRequest request = UpdateDepartmentRequest(
        departmentName: data.departmentName,
      );

      final updateDepartmentRes.UpdateDepartmentResponse? updateDepartmentResponse = await departmentService.updateDepartmentById(id, request);

      if (updateDepartmentResponse != null ) {
        await fetchDepartment(); // Create this similar to getAllOrganizations
        Get.back();
        showSuccessSnackBar(message: updateDepartmentResponse.message);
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
        await fetchDepartment(); // Refresh list after deletion
        Get.back(); // Close modal/dialog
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
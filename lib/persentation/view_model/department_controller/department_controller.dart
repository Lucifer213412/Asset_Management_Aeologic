import 'package:assest_managment/data/service/deparment_service.dart';
import 'package:assest_managment/domain/model/department/department_model.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:get/get.dart';


class DepartmentController extends BaseController {
  var departmentList = <Department>[].obs;
  var isLoading = false.obs;
  var selectedIds = <int>{}.obs;

  // Filters
  Rxn<DateTime> startDate = Rxn<DateTime>();
  Rxn<DateTime> endDate = Rxn<DateTime>();
  Rxn<int> selectedOrgId = Rxn<int>();
  Rxn<int> selectedBranchId = Rxn<int>();

  @override
  void onInit() {
    fetchDepartments();
    super.onInit();
  }

  Future<void> fetchDepartments({bool useFilters = false}) async {
    isLoading.value = true;
    final response = await DepartmentService.fetchDepartment(
     // startDate: useFilters ? startDate.value : null,
     // endDate: useFilters ? endDate.value : null,
    //  organizationId: useFilters ? selectedOrgId.value : null,
      branchId: useFilters ? selectedBranchId.value : null,
    );
    departmentList.assignAll(response);
    isLoading.value = false;
  }

  void applyFilters() => fetchDepartments(useFilters: true);

  void clearFilters() {
    startDate.value = null;
    endDate.value = null;
    selectedOrgId.value = null;
    selectedBranchId.value = null;
    fetchDepartments();
  }

  Future<void> addDepartment(String name, int branchId) async {
    isLoading.value = true;
    final now = DateTime.now();
    final newDepartment = Department(
      id: now.millisecondsSinceEpoch,
      name: name,
      branchId: branchId,
    //  createdAt: now,
     // updatedAt: now,
    );
    await DepartmentService.saveDepartment(newDepartment);
    departmentList.add(newDepartment);
    isLoading.value = false;
  }

  Future<void> editDepartment(int id, String name) async {
    isLoading.value = true;
    final index = departmentList.indexWhere((d) => d.id == id);
    if (index != -1) {
      final old = departmentList[index];
     final updated = Department(
        id: old.id,
        name: name,
        branchId: old.branchId,
        //createdAt: old.createdAt,
        // updatedAt: DateTime.now(),
      );
      await DepartmentService.saveDepartment(updated);
      departmentList[index] = updated;
    }
    isLoading.value = false;
  }

  void deleteDepartment(int id) {
    departmentList.removeWhere((d) => d.id == id);
    selectedIds.remove(id);
  }

  void deleteSelected() {
    departmentList.removeWhere((d) => selectedIds.contains(d.id));
    selectedIds.clear();
  }

  void toggleSelection(int id) {
    selectedIds.contains(id) ? selectedIds.remove(id) : selectedIds.add(id);
  }

  void toggleSelectAll(bool selected) {
    selected
        ? selectedIds.addAll(departmentList.map((e) => e.id))
        : selectedIds.clear();
  }
}
import 'package:assest_managment/domain/model/department/department_model.dart';

class DepartmentService {
  static Future<List<Department>> fetchDepartment({
    int? branchId
  }) async {
    await Future.delayed(const Duration(seconds: 1)); // simulate API

    // Dummy static list for now (replace with real API call & query)
    List<Department> allBranches = [
      Department(id: 1, name: "Department A", branchId: 1),
      Department(id: 2, name: "Department B", branchId: 2),
      Department(id: 3, name: "Department C", branchId: 3),
    ];

    return allBranches.where((branch) {
      bool matches = true;

      if (branchId != null) {
        matches &= branch.branchId == branchId;
      }
      return matches;
    }).toList();
  }
  static Future<bool> saveDepartment(Department branch) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simulate success
  }
}

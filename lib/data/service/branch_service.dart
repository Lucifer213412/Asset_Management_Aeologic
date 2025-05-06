import 'package:assest_managment/domain/model/branch/branch_model.dart';

class BranchService {
  static Future<List<Branch>> fetchBranches({
    DateTime? startDate,
    DateTime? endDate,
    int? organizationId,
  }) async {
    await Future.delayed(const Duration(seconds: 1)); // simulate API

    // Dummy static list for now (replace with real API call & query)
    List<Branch> allBranches = [
      Branch(id: 1, name: "Branch A", location: "Delhi", organizationId: 1, createdAt: DateTime(2024, 3, 1),        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Branch(id: 2, name: "Branch B", location: "Mumbai", organizationId: 2, createdAt: DateTime(2024, 4, 5),        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Branch(id: 3, name: "Branch C", location: "Pune", organizationId: 1, createdAt: DateTime(2024, 4, 8),        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    return allBranches.where((branch) {
      bool matches = true;
      if (startDate != null && endDate != null) {
        matches &= branch.createdAt.isAfter(startDate.subtract(const Duration(days: 1))) &&
            branch.createdAt.isBefore(endDate.add(const Duration(days: 1)));
      }
      if (organizationId != null) {
        matches &= branch.organizationId == organizationId;
      }
      return matches;
    }).toList();
  }
  static Future<bool> saveBranch(Branch branch) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simulate success
  }
}

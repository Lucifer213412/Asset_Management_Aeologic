import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/department/department_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';

class DepartmentService {
  final AppRepository appRepository = AppRepository();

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
  Future<DepartmentResponse> getDepartmentList() async {
    try {
      final DataState<DepartmentResponse> result = await appRepository.getDepartmentList();

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getDepartmentList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getDepartmentList failed: ${result.error ?? 'Unknown error'}");

        showErrorSnackBar(
          message: result.error ?? AppString.defaultErrorMessage,
        );
        return DepartmentResponse(data: []);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getDepartmentList: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return DepartmentResponse(message:AppString.defaultErrorMessage,data: [] );
    }

    // 🔧 This ensures the function always returns a List<UserListModel>
    return DepartmentResponse(data: []);
  }



  static Future<bool> saveDepartment(Department branch) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simulate success
  }
}

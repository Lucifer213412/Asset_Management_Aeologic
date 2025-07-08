import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_request_model.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_response_model.dart' as dep;
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_response_model.dart' as updatedepartmentresp;
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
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
  // Future<DepartmentResponse> getDepartmentList() async {
  //   try {
  //     final DataState<DepartmentResponse> result = await appRepository.getDepartmentList();
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getDepartmentList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getDepartmentList failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return DepartmentResponse();
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getDepartmentList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return DepartmentResponse(message:e.toString() );
  //   }
  //
  //   // 🔧 This ensures the function always returns a List<UserListModel>
  //   return DepartmentResponse();
  // }


  Future<DepartmentResponse> getDepartmentList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    //String? selectedDate,
    // String? updatedFrom,
    // String? updatedTo,
  }) async {
    try {
      final DataState<DepartmentResponse> result = await appRepository.getDepartmentList(search: search, page: page, limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        //selectedDate: selectedDate,
        // updatedFrom: updatedFrom,
        // updatedTo: updatedTo,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getDepartmentList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getDepartmentList failed: ${result.error ?? 'Unknown error'}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
        return DepartmentResponse();
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getDepartmentList: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return DepartmentResponse(message: e.toString());
    }
    return DepartmentResponse();
  }


  static Future<bool> saveDepartment(Department branch) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simulate success
  }

  Future<dep.CreateDepartmentResponse?> createDepartment(CreateDepartmentRequest data) async {
    try {
      final DataState<dep.CreateDepartmentResponse> result = await appRepository.createDepartment(data);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("createDepartment successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("createDepartment failed: ${result.error ?? 'Unknown error'}");

        // Show user-facing error based on known error types
        // showErrorSnackBar(
        //   message: result.data?.message ?? AppString.defaultErrorMessage,
        // );
        return dep.CreateDepartmentResponse(message: result.error);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in createUser: $e");
      showErrorSnackBar(message: e.toString());
      return null;
    }
    return dep.CreateDepartmentResponse();
  }

  Future<StandardDeleteResponse?> deleteDepartment(String id) async {
    try {
      final DataState<StandardDeleteResponse> result = await appRepository.deleteDepartmentById(id);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("deleteDepartment successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("deleteDepartment failed: ${result.error ?? 'Unknown error'}");
        return StandardDeleteResponse(
          statusCode: result.errorCode ?? 500,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in deleteDepartment: $e");
      return StandardDeleteResponse(
        statusCode: 500,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }

  Future<updatedepartmentresp.UpdateDepartmentResponse?> updateDepartmentById(String id, UpdateDepartmentRequest request) async {
    try {
      final DataState<updatedepartmentresp.UpdateDepartmentResponse> result = await appRepository.updateDepartmentById(id, request);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("updateDepartment successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("updateDepartment failed: ${result.error ?? 'Unknown error'}");

        return updatedepartmentresp.UpdateDepartmentResponse(
          status: result.errorCode ?? 400,
          success: false,
          message: result.error?.toString() ?? AppString.defaultErrorMessage,
          //message: result.error ?? AppString.defaultErrorMessage,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in updateDepartmentById: $e");

      return updatedepartmentresp.UpdateDepartmentResponse(
        status: 500,
        success: false,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }


}

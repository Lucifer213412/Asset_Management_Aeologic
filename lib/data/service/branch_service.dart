import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart' as branch_Model;
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_response_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_response_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';

class BranchService {
  final AppRepository appRepository = AppRepository();
  // static Future<List<DummyBranch>> fetchBranches({
  //   DateTime? startDate,
  //   DateTime? endDate,
  //   int? organizationId,
  // }) async {
  //   await Future.delayed(const Duration(seconds: 1)); // simulate API
  //
  //   // Dummy static list for now (replace with real API call & query)
  //   List<DummyBranch> allBranches = [
  //     DummyBranch(id: 1, name: "Branch A", location: "Delhi", organizationId: 1, createdAt: DateTime(2024, 3, 1),        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
  //     ),
  //     DummyBranch(id: 2, name: "Branch B", location: "Mumbai", organizationId: 2, createdAt: DateTime(2024, 4, 5),        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
  //     ),
  //     DummyBranch(id: 3, name: "Branch C", location: "Pune", organizationId: 1, createdAt: DateTime(2024, 4, 8),        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
  //     ),
  //   ];
  //
  //   return allBranches.where((branch) {
  //     bool matches = true;
  //     if (startDate != null && endDate != null) {
  //       matches &= branch.createdAt.isAfter(startDate.subtract(const Duration(days: 1))) &&
  //           branch.createdAt.isBefore(endDate.add(const Duration(days: 1)));
  //     }
  //     if (organizationId != null) {
  //       matches &= branch.organizationId == organizationId;
  //     }
  //     return matches;
  //   }).toList();
  // }
  // static Future<bool> saveBranch(DummyBranch branch) async {
  //   await Future.delayed(const Duration(seconds: 1));
  //   return true; // Simulate success
  // }

  Future<branch_Model.BranchResponse> getBranchesList({
    String search = '',
    int page = 1,
    int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async
  {
    try {
      final result = await appRepository.getBranchList(
        search: search,
        page: page,
        limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getBranchList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    // ✅ Safe default response
    return branch_Model.BranchResponse(
      success: false,
      message: AppString.defaultErrorMessage,
      data: branch_Model.BranchData(
        branches: [],
        pagination: branch_Model.Pagination(
          total: 0,
          page: 0,
          limit: 0,
          totalPages: 0,
          mode: '',
        ),
      ),
    );
  }


  // Future<BranchResponse> getBranchesList({String search = '', int page = 1, int limit = 10}) async {
  //   try {
  //     final DataState<BranchResponse> result = await appRepository.getBranchList(search: search, page: page, limit: limit);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getBranchList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getBranchList failed: ${result.error ?? 'Unknown error'}");
  //       showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
  //       return BranchResponse();
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getBranchList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return BranchResponse(message: e.toString());
  //   }
  //   return BranchResponse();
  // }

  // Future<BranchResponse> getBranchesList() async {
  //   try {
  //     final DataState<BranchResponse> result = await appRepository.getBranchList();
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getBranchList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getBranchList failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return BranchResponse( );
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getBranchList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return BranchResponse(message:e.toString(), );
  //   }
  //
  //   return BranchResponse();
  // }

  Future<BranchResponseByOrgId> getBranchListByOrgID(
      String orgId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async {
    try {
      final DataState<BranchResponseByOrgId> result = await appRepository.getBranchListByOrgID(
        orgId,
        search: search,
        page: page,
        limit: limit,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getBranchListByOrgID successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getBranchListByOrgID failed: ${result.error ?? 'Unknown error'}");

        showErrorSnackBar(
          message: result.error ?? AppString.defaultErrorMessage,
        );
        return BranchResponseByOrgId();
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getBranchListByOrgID: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return BranchResponseByOrgId(message: e.toString());
    }

    return BranchResponseByOrgId();
  }


  // Future<BranchResponseByOrgId> getBranchListByOrgID(String orgId, {int page = 1, int limit = 10}) async {
  //   try {
  //     final DataState<BranchResponseByOrgId> result = await appRepository.getBranchListByOrgID(orgId, page: page, limit: limit);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getBranchList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getBranchList failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return BranchResponseByOrgId();
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getBranchList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return BranchResponseByOrgId(message: e.toString());
  //   }
  //
  //   return BranchResponseByOrgId();
  // }


  // Future<BranchResponseByOrgId> getBranchListByOrgID(String orgId) async {
  //   try {
  //     final DataState<BranchResponseByOrgId> result = await appRepository.getBranchListByOrgID(orgId);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getBranchList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getBranchList failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return BranchResponseByOrgId( );
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getBranchList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return BranchResponseByOrgId(message:e.toString(), );
  //   }
  //
  //   return BranchResponseByOrgId();
  // }

  Future<CreateBranchResponse?> createBranch(CreateBranchRequestModel data) async {
    try {
      final DataState<CreateBranchResponse> result = await appRepository.createBranch(data);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("createBranch successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("createBranch failed: ${result.error ?? 'Unknown error'}");

        // Show user-facing error based on known error types
        // showErrorSnackBar(
        //   message: result.data?.message ?? AppString.defaultErrorMessage,
        // );
        return CreateBranchResponse(message: result.error);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in createUser: $e");
      showErrorSnackBar(message: e.toString());
      return null;
    }
    return CreateBranchResponse();
  }

  Future<StandardDeleteResponse?> deleteBranch(String id) async {
    try {
      final DataState<StandardDeleteResponse> result = await appRepository.deleteBranchById(id);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("deleteBranch successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("deleteBranch failed: ${result.error ?? 'Unknown error'}");

        return StandardDeleteResponse(
          statusCode: result.errorCode ?? 500,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in deleteBranch: $e");
      return StandardDeleteResponse(
        statusCode: 500,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }

  Future<UpdateBranchResponse?> updateBranchById(String id, UpdateBranchRequest request) async {
    try {
      final DataState<UpdateBranchResponse> result = await appRepository.updateBranchById(id, request);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("updateBranch successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("updateBranch failed: ${result.error ?? 'Unknown error'}");

        return UpdateBranchResponse(
          status: result.errorCode ?? 400,
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in updateBranchById: $e");

      return UpdateBranchResponse(
        status: 500,
        success: false,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }


}

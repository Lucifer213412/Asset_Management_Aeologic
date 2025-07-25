import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart' as branch_model;
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_response_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_response_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';

class BranchService {
  final AppRepository appRepository = AppRepository();

  Future<branch_model.BranchResponse> getBranchesList({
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
    return branch_model.BranchResponse(
      success: false,
      message: AppString.defaultErrorMessage,
      data: branch_model.BranchData(
        branches: [],
        pagination: branch_model.Pagination(
          total: 0,
          page: 0,
          limit: 0,
          totalPages: 0,
          mode: '',
        ),
      ),
    );
  }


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

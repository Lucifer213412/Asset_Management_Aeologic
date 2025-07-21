import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_request_model.dart';
import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_response_model.dart';
import 'package:assest_managment/domain/model/assignAsset/delete_assign_asset/delete_assign_asset_by_id.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/assign_asset_response_model.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/get_asset_by_department_id_model.dart' as getAssetByDep;
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/get_users_by_department_id_model.dart' as getUsersByDep;
import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_response.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';

class AssignAssetService {
  final AppRepository appRepository = AppRepository();

  // Future<AssetAssignmentsResponse?> getAllAssignAssets() async {
  //   try {
  //     final result = await appRepository.getAssignAssetList();
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getAllAssignAssets successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getAllAssignAssets failed: ${result.error}");
  //       showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getAllAssignAssets: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   }
  //   return null;
  // }

  Future<AssetAssignmentsResponse?> getAllAssignAssets({
    String? search,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async {
    try {
      final result = await appRepository.getAssignAssetList(
        search: search,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getAllAssignAssets successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getAllAssignAssets failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getAllAssignAssets: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }
    return null;
  }


  // Future<UpdateAssignAssetResponse?> getAssignAssetById(String id) async {
  //   try {
  //     final result = await appRepository.getAssignAssetById(id);
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getAssignAssetById successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getAssignAssetById failed: ${result.error}");
  //       showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getAssignAssetById: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   }
  //   return null;
  // }

  Future<AssignAssetResponse?> createAssignAsset(AssignAssetRequest data) async {
    try {
      final result = await appRepository.createAssignAsset(data);
      if (result is DataSuccess && result.data != null) {
        AppLogger.log("createAssignAsset successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("createAssignAsset failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
        return AssignAssetResponse(
          status: result.errorCode ?? 400,
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in createAssignAsset: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }
    return null;
  }

  Future<UpdateAssignAssetResponse?> updateAssignAssetById(String id, UpdateAssignAssetRequest data) async {
    try {
      final result = await appRepository.updateAssignAssetById(id, data);
      if (result is DataSuccess && result.data != null) {
        AppLogger.log("updateAssignAssetById successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("updateAssignAssetById failed: ${result.error}");
        return UpdateAssignAssetResponse(
          status: result.errorCode ?? 400,
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in updateAssignAssetById: $e");
    }
    return null;
  }

  Future<DeleteAssignAssetResponse?> deleteAssignAssetById(String id) async {
    try {
      final result = await appRepository.deleteAssignAssetById(id);
      if (result is DataSuccess && result.data != null) {
        AppLogger.log("deleteAssignAssetById successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("deleteAssignAssetById failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
        return DeleteAssignAssetResponse(
          status: result.errorCode ?? 400,
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in deleteAssignAssetById: $e");
      return DeleteAssignAssetResponse(
        status: 500,
        success: false,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }


  Future<getAssetByDep.AssetsResponse?> getAssetsByDepartmentId(
      String departmentId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async {
    try {
      final result = await appRepository.getAssetsByDepartmentId(
        departmentId,
        search: search,
        page: page,
        limit: limit,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getAssetsByDepartmentId successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getAssetsByDepartmentId failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getAssetsByDepartmentId: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    // Return default structured response in case of error
    return getAssetByDep.AssetsResponse(
      status: 500,
      success: false,
      message: AppString.defaultErrorMessage,
      data: getAssetByDep.AssetsData(
        assets: [],
        pagination: getAssetByDep.Pagination(
          totalData: 0,
          page: page,
          limit: limit,
          totalPages: 0,
        ),
      ),
    );
  }


  // Future<AssetsResponse?> getAssetsByDepartmentId(String departmentId) async {
  //   try {
  //     final result = await appRepository.getAssetsByDepartmentId(departmentId);
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getAssetsByDepartmentId successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getAssetsByDepartmentId failed: ${result.error}");
  //       showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getAssetsByDepartmentId: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   }
  //   return null;
  // }

  Future<getUsersByDep.UsersResponse?> getUsersByDepartmentId(
      String departmentId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async {
    try {
      final result = await appRepository.getUserByDepartmentId(
        departmentId,
        search: search,
        page: page,
        limit: limit,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getUsersByDepartmentId successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getUsersByDepartmentId failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getUsersByDepartmentId: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    // ✅ Return safe default response
    return getUsersByDep.UsersResponse(
      status: 500,
      success: false,
      message: AppString.defaultErrorMessage,
      data: getUsersByDep.UsersData(
        users: [],
        pagination: getUsersByDep.Pagination(
          //totalData: 0,
          page: page,
          limit: limit,
          totalPages: 0,
        ),
      ),
    );
  }

  // Future<UsersResponse?> getUsersByDepartmentId(String departmentId) async {
  //   try {
  //     final result = await appRepository.getUserByDepartmentId(departmentId);
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getUsersByDepartmentId successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getUsersByDepartmentId failed: ${result.error}");
  //       showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getUsersByDepartmentId: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //   }
  //   return null;
  // }

  Future<BranchResponse> getBranchesList({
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
    return BranchResponse(
      success: false,
      message: AppString.defaultErrorMessage,
      data: BranchData(
        branches: [],
      ),
    );
  }


}
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/asset/create_asset/create_asset_request_model.dart';
import 'package:assest_managment/domain/model/asset/standard_asset_request/standard_asset_request_model.dart';
import 'package:assest_managment/domain/model/asset/create_asset/create_asset_response_model.dart';
import 'package:assest_managment/domain/model/asset/delete_asset/delete_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/asset/update_asset/update_asset_response_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';

class AssetService {
  final AppRepository appRepository = AppRepository();
  // static final List<AssetModel> _dummyAssets = [
  //   AssetModel(
  //     id: 1,
  //     name: 'Laptop',
  //     uniqueId: 'ASSET001',
  //     brand: 'Dell',
  //     model: 'XPS 13',
  //     serialNumber: 'SN123456',
  //     status: 'Active',
  //     description: 'Office laptop',
  //     branchId: 3,
  //     departmentId: 3,
  //   ),
  //   AssetModel(
  //     id: 2,
  //     name: 'Projector',
  //     uniqueId: 'ASSET002',
  //     brand: 'Epson',
  //     model: 'EB-S41',
  //     serialNumber: 'SN654321',
  //     status: 'In Use',
  //     description: 'Conference room projector',
  //     branchId: 1,
  //     departmentId: 1,
  //   ),
  // ];
  //
  // /// Simulates an API call to fetch assets.
  // /// Returns a copy of the dummy assets list after a delay.
  // static Future<List<AssetModel>> fetchAssets() async {
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   return List<AssetModel>.from(_dummyAssets);
  // }

  /// Simulates an API call to add a new asset.
  /// The asset is added to the dummy asset list after a short delay.
  // static Future<void> addAsset(AssetModel asset) async {
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   _dummyAssets.add(asset);
  // }
  //
  // static Future<void> deleteAsset(int id) async {
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   _dummyAssets.removeWhere((asset) => asset.id == id);
  // }
  //
  // static Future<void> updateAsset(AssetModel updatedAsset) async {
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   final index = _dummyAssets.indexWhere((a) => a.id == updatedAsset.id);
  //   if (index != -1) _dummyAssets[index] = updatedAsset;
  // }

  Future<AssetResponse> getAssetList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    //String? selectedDate,
  }) async
  {
    try {
      final DataState<AssetResponse> result = await appRepository.getAssetList(search: search,page: page, limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        //selectedDate: selectedDate,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getAssetList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getAssetList failed: ${result.error ?? 'Unknown error'}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
        return AssetResponse();
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getAssetList: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return AssetResponse(message: AppString.defaultErrorMessage);
    }
    return AssetResponse();
  }

  // Future<AssetResponse> getAssetList() async {
  //   try {
  //     final DataState<AssetResponse> result = await appRepository.getAssetList();
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getAssetList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getAssetList failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return AssetResponse();
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getAssetList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return AssetResponse(message: AppString.defaultErrorMessage);
  //   }
  //
  //   return AssetResponse();
  // }

  Future<StandardDeleteResponse?> deleteAsset(String id, DeleteAssetRequest requestData) async {
    try {
      final DataState<StandardDeleteResponse> result =
      await appRepository.deleteAssetById(id, requestData);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("deleteAsset successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("deleteAsset failed: ${result.error ?? 'Unknown error'}");
        return StandardDeleteResponse(
          statusCode: result.errorCode ?? 500,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in deleteAsset: $e");
      return StandardDeleteResponse(
        statusCode: 500,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }

  Future<CreateAssetResponse?> createAsset(CreateAssetRequest data) async {
    try {
      final DataState<CreateAssetResponse> result = await appRepository.createAsset(data);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("createAsset successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("createAsset failed: ${result.error}");
        return CreateAssetResponse(message: result.error);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in createAsset: $e");
      showErrorSnackBar(message: e.toString());
      return null;
    }
    return null;
  }

  Future<UpdateAssetResponse?> updateAssetById(String id, StandardAssetRequest request) async {
    try {
      final DataState<UpdateAssetResponse> result =
      await appRepository.updateAssetById(id, request);

      if (result is DataSuccess  && result.data != null) {
        AppLogger.log("updateAsset successful.");
        return result.data;
      } else if (result is DataFailed) {
        AppLogger.logError("updateAsset failed: ${result.error ?? 'Unknown error'}");
        return UpdateAssetResponse(
          status: result.errorCode ?? 400,
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in updateAssetById: $e");
      return UpdateAssetResponse(
        status: 500,
        success: false,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }

}

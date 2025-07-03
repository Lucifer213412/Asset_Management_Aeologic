import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
import 'package:assest_managment/domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart';
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart' as getOrg;
import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/domain/model/organization/update_organization/update_organization_by_id_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';


class OrganizationService {
  final AppRepository appRepository = AppRepository();

  // Future<getOrg.OrganizationByIdModel> getOrganizationList() async {
  //   try {
  //     final DataState<getOrg.OrganizationByIdModel> result = await appRepository.getOrganizationList();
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
  //       return getOrg.OrganizationByIdModel(statusCode: result.errorCode ?? 500,
  //         message: result.error ?? AppString.defaultErrorMessage,
  //         data: getOrg.OrganizationData(organizations: [], pagination: Pagination(totalData: 0, page: 0, limit: 0, totalPages: 0, mode: '')),);
  //
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getDepartmentList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return getOrg.OrganizationByIdModel(message:AppString.defaultErrorMessage);
  //   }
  //
  //   // 🔧 This ensures the function always returns a List<UserListModel>
  //   return getOrg.OrganizationByIdModel();
  // }

  Future<getOrg.OrganizationByIdModel> getOrganizationList({
    String search = '',
    int page = 1,
    int limit = 15,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
    // String? updatedFrom,
    // String? updatedTo,
  }) async {
    try {
      final result = await appRepository.getOrganizationList(
        search: search,
        page: page,
        limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
        // updatedFrom: updatedFrom,
        // updatedTo: updatedTo,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getOrganizationList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    return getOrg.OrganizationByIdModel(
      statusCode: 500,
      message: AppString.defaultErrorMessage,
      data: getOrg.OrganizationData(
        organizations: [],
        pagination: getOrg.Pagination(
          totalData: 0,
          page: 0,
          limit: 0,
          totalPages: 0,
          mode: '',
        ),
      ),
    );
  }


  // Future<getOrg.OrganizationByIdModel> getOrganizationList({String search = '',int page = 1, int limit = 15}) async {
  //   try {
  //     final DataState<getOrg.OrganizationByIdModel> result =
  //     await appRepository.getOrganizationList(search: search,page: page, limit: limit);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getOrganizationList successful.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getOrganizationList failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //
  //       return getOrg.OrganizationByIdModel(
  //         statusCode: result.errorCode ?? 500,
  //         message: result.error ?? AppString.defaultErrorMessage,
  //         data: getOrg.OrganizationData(
  //           organizations: [],
  //           pagination: getOrg.Pagination(
  //             totalData: 0,
  //             page: 0,
  //             limit: 0,
  //             totalPages: 0,
  //             mode: '',
  //           ),
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getOrganizationList: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //
  //     return getOrg.OrganizationByIdModel(
  //       statusCode: 500,
  //       message: AppString.defaultErrorMessage,
  //       data: getOrg.OrganizationData(
  //         organizations: [],
  //         pagination: getOrg.Pagination(
  //           totalData: 0,
  //           page: 0,
  //           limit: 0,
  //           totalPages: 0,
  //           mode: '',
  //         ),
  //       ),
  //     );
  //   }
  //
  //   // ✅ Final fallback return to avoid null return
  //   return getOrg.OrganizationByIdModel(
  //     statusCode: 500,
  //     message: AppString.defaultErrorMessage,
  //     data: getOrg.OrganizationData(
  //       organizations: [],
  //       pagination: getOrg.Pagination(
  //         totalData: 0,
  //         page: 0,
  //         limit: 0,
  //         totalPages: 0,
  //         mode: '',
  //       ),
  //     ),
  //   );
  // }

  Future<CreateOrganizationResponse> createOrganization(StandardOrganizationRequest data) async {
    try {
      final DataState<CreateOrganizationResponse> result = await appRepository.createOrganization(data);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("createOrganization successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("createOrganization failed: ${result.error ?? 'Unknown error'}");

        // Show user-facing error based on known error types
        return CreateOrganizationResponse(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in createOrganization: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return CreateOrganizationResponse(message: e.toString());
    }
    return CreateOrganizationResponse();
  }

  Future<StandardDeleteResponse?> deleteOrganization(String id) async {
    try {
      final DataState<StandardDeleteResponse> result = await appRepository.deleteOrganizationById(id);

      if (result is DataSuccess ) {
        AppLogger.log("deleteOrganization successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("deleteOrganization failed: ${result.error ?? 'Unknown error'}");

        return StandardDeleteResponse(
          statusCode: result.errorCode ?? 500,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in deleteOrganization: $e");
      return StandardDeleteResponse(
        statusCode: 500,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }

  Future<UpdateOrganizationResponse?> updateOrganizationById(String id, StandardOrganizationRequest request) async {
    try {
      final DataState<UpdateOrganizationResponse> result = await appRepository.updateOrganizationById(id, request);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("updateOrganization successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("updateOrganization failed: ${result.error ?? 'Unknown error'}");

        return UpdateOrganizationResponse(
          status: result.errorCode,
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in updateOrganizationById: $e");

      return UpdateOrganizationResponse(
        status: 500,
        success: false,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }


  Future<FetchOrganizationById?> getOrganizationById(String id) async {
    try {
      final result = await appRepository.getOrganizationById(id);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getOrganizationById successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getOrganizationById failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getOrganizationById: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    return null;
  }


}


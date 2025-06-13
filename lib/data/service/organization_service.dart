import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/domain/model/organization/update_organization/update_organization_by_id_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';


class OrganizationService {
  final AppRepository appRepository = AppRepository();
  static Future<List<DummyOrganization>> fetchOrganizations() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      DummyOrganization(id: 1, name: "Google"),
      DummyOrganization(id: 2, name: "Amazon"),
      DummyOrganization(id: 3, name: "Microsoft"),
    ];
  }
  Future<OrganizationResponse> getOrganizationList() async {
    try {
      final DataState<OrganizationResponse> result = await appRepository.getOrganizationList();

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getDepartmentList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getDepartmentList failed: ${result.error ?? 'Unknown error'}");

        showErrorSnackBar(
          message: result.error ?? AppString.defaultErrorMessage,
        );
        return OrganizationResponse(organizations: [ ]);

      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getDepartmentList: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return OrganizationResponse(message:AppString.defaultErrorMessage,organizations: [] );
    }

    // 🔧 This ensures the function always returns a List<UserListModel>
    return OrganizationResponse(organizations: []);
  }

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

      if (result is DataSuccess && result.data != null) {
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

}


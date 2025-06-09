// import 'dart:convert';
// import 'dart:io';
// import 'package:dio/dio.dart';
import 'dart:convert';

import 'package:assest_managment/core/constants/api_urls_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/asset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/auth/log_in_response_model.dart';
import 'package:assest_managment/domain/model/branch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/branch_model.dart';
import 'package:assest_managment/domain/model/dashboard/dashboard_model.dart';
import 'package:assest_managment/domain/model/department/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/department/department_model.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_request_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:dio/dio.dart';
import 'api_services.dart';
import 'client/dio_client.dart';

class ApiImpl extends ApiServices {
  late DioClient dioClient;

  ApiImpl() {
    // final Dio dio = Dio(BaseOptions(
    //   baseUrl: ApiUrlsConstant.baseUrl,
    //   receiveDataWhenStatusError: true,
    // ));

    // if (kDebugMode) {
    //   dio.interceptors.add(AuthTokenInterceptor(dio));
    // }

    dioClient = DioClient(ApiUrlsConstant.baseUrl, dio);
  }

  final Dio dio = Dio(BaseOptions(
    baseUrl: ApiUrlsConstant.baseUrl,
    receiveDataWhenStatusError: true,
    // validateStatus: (status) {
    //   return status! <= 500;
    // }
  ));

  String getErrorFromException(DioException e) {
    if (e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return AppString.connectionTimeout;
    } else if (e.type == DioExceptionType.cancel) {
      return AppString.cancelRequest;
    } else if (e.type == DioExceptionType.badResponse) {
      int statusCode = (e).response?.statusCode ?? 0;
      if (statusCode == 400) {
        return AppString.badRequest;
      } else if (statusCode == 401) {
        return AppString.unauthorized;
      } else if (statusCode == 403) {
        return AppString.forbidden;
      } else if (statusCode == 404) {
        return AppString.notFound;
      } else if (statusCode == 500) {
        return AppString.internalServerError;
      } else if (statusCode == 502) {
        return AppString.badGateAway;
      } else if (statusCode == 429) {
        return AppString.soManyBadRequest;
      } else if (statusCode == 426) {
        return AppString.soManyBadRequest;
      } else if (statusCode == 503) {
        return AppString.soManyBadRequest;
      } else {
        return AppString.defaultErrorMessage;
      }
    } else if (e.type == DioExceptionType.unknown ||
        e.type == DioExceptionType.connectionError) {
      if (e.message?.contains("SocketException") ?? true) {
        return AppString.unexpectedErrorOccurred;
      } else {
        return AppString.noInternet;
      }
    } else {
      return AppString.defaultErrorMessage;
    }
  }

  @override
  Future<DataState<LoginResponse>> loginUser(
  String userEmailId, String password) async {
    try {
      var data = jsonEncode({
    'email': userEmailId,
    'password': password,
    });

      var response = await dio.post(
        ApiUrlsConstant.logInUrl,
        options: Options(headers: <String, String>{
          'Content-type': 'application/json',
        }),
        data: data,
      );
      // Response response = await _dio.post(
      //   url,
      //   data: jsonEncode({
      //     'email': userMobileNumber,
      //     'password': password,
      //   }),
      //   options: Options(headers: <String, String>{
      //     'Content-type': 'application/json',
      //   }),
      // );

      if (response.statusCode == 200) {
        AppLogger.log(
            "data: ${response.requestOptions.data.toString()}, loginUser response in API impl: ${response.data}");
        return DataSuccess(LoginResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            " loginUser error response: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
            error: response.data['message'], errorCode: response.statusCode);
      }
    } on DioException catch (e) {
      AppLogger.log("loginUser error code ${e.response?.statusCode.toString()}");
      return DataFailed(
        error: getErrorFromException(e),
      );
    }
  }

  @override
  Future<DataState<CreateUserResponse>> createUser(CreateUserRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.post(
        ApiUrlsConstant.getCreateUserUrl,
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.log("Create User Success: ${response.data}");
        return DataSuccess(CreateUserResponse.fromJson(response.data));
      } else {
        AppLogger.logError("Create User Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log("loginUser error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }
  @override
  // Future<DataState<UserListResponse>> getUserList() async {
  //   String accessToken = SharedPreference.accessToken();
  //   AppLogger.log(accessToken);
  //   try {
  //     final response = await dioClient.get(
  //       ApiUrlsConstant.getCreateUserUrl,
  //       // options: Options(headers: {
  //       //   'Content-Type': 'application/json',
  //       //   'Authorization': "Bearer $accessToken",
  //       // }
  //      // ),
  //     );
  //
  //     if (response.statusCode == 200 ) {
  //             AppLogger.log("getUser response: ${response.data}");
  //
  //             List<UserListModel> users = (response.data as List)
  //                 .map((e) => UserListModel.fromJson(e as Map<String, dynamic>))
  //                 .toList();
  //
  //             return DataSuccess();
  //     } else {
  //       AppLogger.logError("Get User Error: ${response.statusCode} ${response.statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     // final error = getErrorFromException(e);
  //     // AppLogger.logError("Dio Exception in createUser: $error");
  //     // return DataFailed(error: error, errorCode: e.response?.statusCode);
  //     AppLogger.log("get User error code ${e.response?.statusCode.toString()}");
  //     throw (getErrorFromException(e));
  //   }
  // }

  Future<DataState<UserListResponse>> getUserList() async {
    String accessToken = SharedPreference.accessToken();
    AppLogger.log(accessToken);

    try {
      final response = await dioClient.get(
        ApiUrlsConstant.getCreateUserUrl,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("getUser response: ${response.data}");

        // Parse full response object
        final userListResponse = UserListResponse.fromJson(response.data);

        return DataSuccess(userListResponse);
      } else {
        AppLogger.logError("Get User Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("getUser Dio error code: ${e.response?.statusCode}");
      return DataFailed(
        error: getErrorFromException(e),
        errorCode: e.response?.statusCode,
      );
    }
  }


  // @override
  // Future<DataState<List<UserListModel>>> getUserList() async {
  //   String accessToken = SharedPreference.accessToken();
  //
  //   try {
  //     final response = await dioClient.get(
  //       ApiUrlsConstant.getCreateUserUrl,
  //       options: Options(headers: {
  //         'Authorization': 'Bearer $accessToken',
  //         'Content-Type': 'application/json',
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("getUser response: ${response.data}");
  //
  //       List<UserListModel> users = (response.data as List)
  //           .map((e) => UserListModel.fromJson(e as Map<String, dynamic>))
  //           .toList();
  //
  //       return DataSuccess(users);
  //     } else {
  //       AppLogger.logError("getUser failed: ${response.statusCode} ${response.statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log("getUser error code ${e.response?.statusCode.toString()}");
  //     throw (getErrorFromExceuption(e));
  //   }
  // }

  @override
  Future<DataState<BranchResponse>> getBranchList() async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dio.get(
        ApiUrlsConstant.getAllBranchesUrl,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 ) {
        AppLogger.log("getAllBranches response: ${response.data}");
        //
        // List<BranchResponse> branchList = (response.data as List)
        //     .map((e) => BranchResponse.fromJson(e as Map<String, dynamic>))
        //     .toList();

        return DataSuccess(BranchResponse.fromJson(response.data));
      } else {
        AppLogger.logError("getAllBranches Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log("getAllBranches error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID( String orgId)async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getBranchesByOrgIdUrl}/$orgId/branches"
        "";
    try {
      final response = await dioClient.get(
        url,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 ) {
        AppLogger.log("get branchList response: ${response.data}");
        final branchResponse = BranchResponseByOrgId.fromJson(response.data);
        return DataSuccess(branchResponse);
        // List<BranchResponse> branchList = (response.data as List)
        //     .map((e) => BranchResponse.fromJson(e as Map<String, dynamic>))
        //     .toList();
        //
        // return DataSuccess(branchList);

      } else {
        AppLogger.logError("Get branchList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log("Get branchList error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<DepartmentResponse>> getDepartmentList()async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dio.get(
        ApiUrlsConstant.getAllDepartmentsUrl,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 ) {
        AppLogger.log("get departmentList response: ${response.data}");

        // List<DepartmentResponse> departmentList = (response.data as List)
        //     .map((e) => DepartmentResponse.fromJson(e as Map<String, dynamic>))
        //     .toList();

        return DataSuccess(DepartmentResponse.fromJson(response.data));
      } else {
        AppLogger.logError("get departmentList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log("departmentList error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }
  @override //
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getDepartmentByBranchIdUrl}/$branchId/departments";

    try {
      final response = await dioClient.get(
        url,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get departmentList response: ${response.data}");

        final departmentResponse = DepartmentResponseByBranchID.fromJson(response.data);

        return DataSuccess(departmentResponse);
      } else {
        AppLogger.logError("get departmentList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("departmentList error code ${e.response?.statusCode.toString()}");
      throw getErrorFromException(e);
    }
  }

  @override
  Future<DataState<OrganizationResponse>> getOrganizationList()async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dio.get(
        ApiUrlsConstant.getAllOrganizationsUrl,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 ) {
        AppLogger.log("getOrganizationList response: ${response.data}");

        // List<OrganizationResponse> organizationList = (response.data as List)
        //     .map((e) => OrganizationResponse.fromJson(e as Map<String, dynamic>))
        //     .toList();

        return DataSuccess(OrganizationResponse.fromJson(response.data));
      } else {
        AppLogger.logError("getOrganizationList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log("getOrganizationList error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<DashboardResponse>> getDashboard() async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dio.get(
        ApiUrlsConstant.dashboardUrl,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 ) {
        AppLogger.log("DashboardList response: ${response.data}");

        // List<OrganizationResponse> organizationList = (response.data as List)
        //     .map((e) => OrganizationResponse.fromJson(e as Map<String, dynamic>))
        //     .toList();

        return DataSuccess(DashboardResponse.fromJson(response.data));
      } else {
        AppLogger.logError("DashboardList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log("DashboardList error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<AssetResponse>> getAssetList() async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dio.get(
        ApiUrlsConstant.assetListUrl, // Ensure this URL is defined in your constants
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': "Bearer $accessToken",
          },
        ),
      );

      if (response.statusCode == 200) {
        AppLogger.log("AssetList response: ${response.data}");

        return DataSuccess(AssetResponse.fromJson(response.data));
      } else {
        AppLogger.logError("AssetList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("AssetList error code ${e.response?.statusCode.toString()}");
      throw getErrorFromException(e);
    }
  }



}

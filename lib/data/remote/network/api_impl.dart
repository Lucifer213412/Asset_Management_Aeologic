// import 'dart:convert';
// import 'dart:io';
// import 'package:dio/dio.dart';
import 'dart:convert';

import 'package:assest_managment/core/constants/api_urls_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/asset/create_asset/create_asset_request_model.dart';
import 'package:assest_managment/domain/model/asset/standard_asset_request/standard_asset_request_model.dart';
import 'package:assest_managment/domain/model/asset/create_asset/create_asset_response_model.dart';
import 'package:assest_managment/domain/model/asset/delete_asset/delete_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/asset/update_asset/update_asset_response_model.dart';
import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_request_model.dart';
import 'package:assest_managment/domain/model/assignAsset/create_assign_asset/create_assign_asset_response_model.dart';
import 'package:assest_managment/domain/model/assignAsset/delete_assign_asset/delete_assign_asset_by_id.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/assign_asset_response_model.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/get_asset_by_department_id_model.dart';
import 'package:assest_managment/domain/model/assignAsset/get_assign_asset/get_users_by_department_id_model.dart';
import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/assignAsset/update_assign_asset/update_assign_asset_by_id_response.dart';
import 'package:assest_managment/domain/model/auth/log_in_response_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_id_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch/create_branch_response_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_response_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_request_model.dart';
import 'package:assest_managment/domain/model/dashboard/dashboard_model.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_request_model.dart';
import 'package:assest_managment/domain/model/department/create_department/create_department_response_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_id_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_request_model.dart';
import 'package:assest_managment/domain/model/department/update_department/update_department_response_model.dart';
import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
import 'package:assest_managment/domain/model/organization/fetch_organization_model/fetch_org_by_id_response_model.dart';
import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
import 'package:assest_managment/domain/model/organization/update_organization/update_organization_by_id_model.dart';
import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_response_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/user/update_user/update_user_response_model.dart';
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
    // If response exists and contains a message, prefer that
    final serverMessage = e.response?.data?['message'];
    final statusCode = e.response?.statusCode ?? 0;

    if (serverMessage != null && statusCode < 500) {
      return serverMessage.toString(); // Prefer API-provided message
    }

    if (e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return AppString.connectionTimeout;
    } else if (e.type == DioExceptionType.cancel) {
      return AppString.cancelRequest;
    } else if (e.type == DioExceptionType.badResponse) {
      // Static fallback messages for 5xx and others
      switch (statusCode) {
        case 400:
          return AppString.badRequest;
        case 401:
          return AppString.unauthorized;
        case 403:
          return AppString.forbidden;
        case 404:
          return AppString.notFound;
        case 409:
          return "Already exists";
        case 500:
          return AppString.internalServerError;
        case 502:
        case 503:
        case 429:
        case 426:
          return AppString.soManyBadRequest;
        default:
          return AppString.defaultErrorMessage;
      }
    } else if (e.type == DioExceptionType.unknown ||
        e.type == DioExceptionType.connectionError) {
      if (e.message?.contains("SocketException") ?? false) {
        return AppString.noInternet;
      } else {
        return AppString.unexpectedErrorOccurred;
      }
    }

    return AppString.defaultErrorMessage;
  }

  @override
  Future<DataState<LoginResponse>> loginUser(String userEmailId, String password) async {
    try {
      var data = jsonEncode({
        'email': userEmailId,
        'password': password,
      });

      var response = await dioClient.post(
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
            "data: ${response.requestOptions.data
                .toString()}, loginUser response in API impl: ${response
                .data}");
        return DataSuccess(LoginResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            " loginUser error response: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
            error: response.data['message'], errorCode: response.statusCode);
      }
    } on DioException catch (e) {
      AppLogger.log(
          "loginUser error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<CreateUserResponse>> createUser(StandardUserRequest data) async {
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
        AppLogger.logError("Create User Error: ${response.statusCode} ${response
            .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      // final error = getErrorFromException(e);
      // AppLogger.logError("Dio Exception in createUser: $error");
      // return DataFailed(error: error, errorCode: e.response?.statusCode);
      AppLogger.log(
          "loginUser error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  //@override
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

  @override
  Future<DataState<UserListResponse>> getUserList({String search = '', int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async
  {
    String accessToken = SharedPreference.accessToken();
    AppLogger.log(accessToken);

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
      if (createdFrom != null) 'from_date': createdFrom,
      if (createdTo != null) 'to_date': createdTo,
      if (selectedDate != null) 'selectedDate': selectedDate,
      // if (startDate != null) 'startDate': startDate,
      // if (endDate != null) 'endDate': endDate,
      // if (orgId != null) 'organizationId': orgId,
    };

    final uri = Uri.parse(ApiUrlsConstant.getCreateUserUrl).replace(queryParameters: queryParams);
    try {
      final response = await dio.get(
        uri.toString(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("getUser response: ${response.data}");
        // Parse full response object
        // final userListResponse = UserListResponse.fromJson(response.data);
        return DataSuccess(UserListResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Get User Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("getUser Dio error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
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
  Future<DataState<BranchResponse>> getBranchList({
    String search = '',
    int page = 1,
    int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async
  {
    String accessToken = SharedPreference.accessToken();

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
      if (createdFrom != null) 'createdFrom': createdFrom,
      if (createdTo != null) 'createdTo': createdTo,
      if (selectedDate != null) 'selectedDate': selectedDate,
      // if (startDate != null) 'startDate': startDate,
      // if (endDate != null) 'endDate': endDate,
      // if (orgId != null) 'organizationId': orgId,
    };

    final uri = Uri.parse(ApiUrlsConstant.getAllBranchesUrl).replace(queryParameters: queryParams);

    try {
      final response = await dio.get(
        uri.toString(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("getAllBranches response: ${response.data}");
        return DataSuccess(BranchResponse.fromJson(response.data));
      } else {
        AppLogger.logError("getAllBranches Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("getAllBranches error code ${e.response?.statusCode.toString()}");
      throw getErrorFromException(e);
    }
  }


  // @override
  // Future<DataState<BranchResponse>> getBranchList({String search = '' ,int page = 1, int limit = 10}) async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       "${ApiUrlsConstant.getAllBranchesUrl}?page=$page&limit=$limit&searchTerm=$search",
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("getAllBranches response: ${response.data}");
  //       return DataSuccess(BranchResponse.fromJson(response.data));
  //     } else {
  //       AppLogger.logError("getAllBranches Error: ${response.statusCode} ${response.statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log("getAllBranches error code ${e.response?.statusCode.toString()}");
  //     throw getErrorFromException(e);
  //   }
  // }

  // @override
  // Future<DataState<BranchResponse>> getBranchList() async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       ApiUrlsConstant.getAllBranchesUrl,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("getAllBranches response: ${response.data}");
  //       //
  //       // List<BranchResponse> branchList = (response.data as List)
  //       //     .map((e) => BranchResponse.fromJson(e as Map<String, dynamic>))
  //       //     .toList();
  //
  //       return DataSuccess(BranchResponse.fromJson(response.data));
  //     } else {
  //       AppLogger.logError(
  //           "getAllBranches Error: ${response.statusCode} ${response
  //               .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     // final error = getErrorFromException(e);
  //     // AppLogger.logError("Dio Exception in createUser: $error");
  //     // return DataFailed(error: error, errorCode: e.response?.statusCode);
  //     AppLogger.log(
  //         "getAllBranches error code ${e.response?.statusCode.toString()}");
  //     throw (getErrorFromException(e));
  //   }
  // }

  // @override
  // Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId) async {
  //   String accessToken = SharedPreference.accessToken();
  //   String url = "${ApiUrlsConstant.getBranchesByOrgIdUrl}/$orgId/branches";
  //   try {
  //     final response = await dioClient.get(
  //       url,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get branchList response: ${response.data}");
  //       final branchResponse = BranchResponseByOrgId.fromJson(response.data);
  //       return DataSuccess(branchResponse);
  //       // List<BranchResponse> branchList = (response.data as List)
  //       //     .map((e) => BranchResponse.fromJson(e as Map<String, dynamic>))
  //       //     .toList();
  //       //
  //       // return DataSuccess(branchList);
  //
  //     } else {
  //       AppLogger.logError(
  //           "Get branchList Error: ${response.statusCode} ${response
  //               .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     // final error = getErrorFromException(e);
  //     // AppLogger.logError("Dio Exception in createUser: $error");
  //     // return DataFailed(error: error, errorCode: e.response?.statusCode);
  //     AppLogger.log(
  //         "Get branchList error code ${e.response?.statusCode.toString()}");
  //     throw (getErrorFromException(e));
  //   }
  // }

  @override
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(
      String orgId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async
  {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getBranchesByOrgIdUrl}/$orgId/branches";

    final queryParams = {
      'page': page,
      'limit': limit,
      'searchTerm': search,
    };

    try {
      final response = await dioClient.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get branchListByOrgID response: ${response.data}");
        final branchResponse = BranchResponseByOrgId.fromJson(response.data);
        return DataSuccess(branchResponse);
      } else {
        AppLogger.logError("Get branchListByOrgID Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("Get branchListByOrgID error code ${e.response?.statusCode.toString()}");
      throw getErrorFromException(e);
    }
  }


  // @override
  // Future<DataState<DepartmentResponse>> getDepartmentList() async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       ApiUrlsConstant.getAllDepartmentsUrl,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get departmentList response: ${response.data}");
  //
  //       // List<DepartmentResponse> departmentList = (response.data as List)
  //       //     .map((e) => DepartmentResponse.fromJson(e as Map<String, dynamic>))
  //       //     .toList();
  //
  //       return DataSuccess(DepartmentResponse.fromJson(response.data));
  //     } else {
  //       AppLogger.logError(
  //           "get departmentList Error: ${response.statusCode} ${response
  //               .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     // final error = getErrorFromException(e);
  //     // AppLogger.logError("Dio Exception in createUser: $error");
  //     // return DataFailed(error: error, errorCode: e.response?.statusCode);
  //     AppLogger.log(
  //         "departmentList error code ${e.response?.statusCode.toString()}");
  //     throw (getErrorFromException(e));
  //   }
  // }

  @override
  Future<DataState<DepartmentResponse>> getDepartmentList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async
  {
    String accessToken = SharedPreference.accessToken();


    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
      if (createdFrom != null) 'from_date': createdFrom,
      if (createdTo != null) 'to_date': createdTo,
      //if (selectedDate != null) 'selectedDate': selectedDate,
      // if (startDate != null) 'startDate': startDate,
      // if (endDate != null) 'endDate': endDate,
      // if (orgId != null) 'organizationId': orgId,
    };

    final uri = Uri.parse(ApiUrlsConstant.getAllDepartmentsUrl).replace(queryParameters: queryParams);

    try {
      final response = await dio.get(
        uri.toString(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );
      // final response = await dio.get(
      //   "${ApiUrlsConstant.getAllDepartmentsUrl}?page=$page&limit=$limit&searchTerm=$search",
      //     options: Options(headers: {
      //     'Content-Type': 'application/json',
      //     'Authorization': "Bearer $accessToken",
      //   }),
      // );

      if (response.statusCode == 200) {
        AppLogger.log("getDepartmentList response: ${response.data}");
        return DataSuccess(DepartmentResponse.fromJson(response.data));
      } else {
        AppLogger.logError("getDepartmentList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("getDepartmentList error code ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }

  // @override
  // Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(
  //     String branchId, {
  //       int page = 1,
  //       int limit = 10,
  //     }) async
  // {
  //   String accessToken = SharedPreference.accessToken();
  //   String url = "${ApiUrlsConstant.getDepartmentByBranchIdUrl}/$branchId/departments";
  //
  //   try {
  //     final response = await dioClient.get(
  //       url,
  //       queryParameters: {
  //         'page': page,
  //         'limit': limit,
  //       },
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get departmentList response: ${response.data}");
  //
  //       final departmentResponse = DepartmentResponseByBranchID.fromJson(response.data);
  //       return DataSuccess(departmentResponse);
  //     } else {
  //       AppLogger.logError(
  //         "get departmentList Error: ${response.statusCode} ${response.statusMessage}",
  //       );
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log("departmentList error code ${e.response?.statusCode.toString()}");
  //     throw getErrorFromException(e);
  //   }
  // }


  @override
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(
      String branchId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async
  {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getDepartmentByBranchIdUrl}/$branchId/departments";

    final queryParams = {
      'page': page,
      'limit': limit,
      'searchTerm': search,
    };

    try {
      final response = await dioClient.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get departmentListByBranchID response: ${response.data}");

        final departmentResponse = DepartmentResponseByBranchID.fromJson(response.data);
        return DataSuccess(departmentResponse);
      } else {
        AppLogger.logError(
          "get departmentListByBranchID Error: ${response.statusCode} ${response.statusMessage}",
        );
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("departmentListByBranchID error code ${e.response?.statusCode.toString()}");
      throw getErrorFromException(e);
    }
  }

  // @override //
  // Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId) async {
  //   String accessToken = SharedPreference.accessToken();
  //   String url = "${ApiUrlsConstant
  //       .getDepartmentByBranchIdUrl}/$branchId/departments";
  //
  //   try {
  //     final response = await dioClient.get(
  //       url,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get departmentList response: ${response.data}");
  //
  //       final departmentResponse = DepartmentResponseByBranchID.fromJson(
  //           response.data);
  //
  //       return DataSuccess(departmentResponse);
  //     } else {
  //       AppLogger.logError(
  //           "get departmentList Error: ${response.statusCode} ${response
  //               .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log(
  //         "departmentList error code ${e.response?.statusCode.toString()}");
  //     throw getErrorFromException(e);
  //   }
  // }

  @override
  Future<DataState<OrganizationByIdModel>> getOrganizationList({
    String search = '',
    int page = 1,
    int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate
    // String? updatedFrom,
    // String? updatedTo,
  }) async
  {
    String accessToken = SharedPreference.accessToken();

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
      if (createdFrom != null) 'createdFrom': createdFrom,
      if (createdTo != null) 'createdTo': createdTo,
      if (selectedDate != null) 'selectedDate': selectedDate,
      // if (updatedFrom != null) 'updatedFrom': updatedFrom,
      // if (updatedTo != null) 'updatedTo': updatedTo,
    };

    final uri = Uri.parse(ApiUrlsConstant.getAllOrganizationsUrl).replace(queryParameters: queryParams);

    try {
      final response = await dio.get(
        uri.toString(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        return DataSuccess(OrganizationByIdModel.fromJson(response.data));
      } else {
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw getErrorFromException(e);
    }
  }


  // @override
  // Future<DataState<OrganizationByIdModel>> getOrganizationList({String search = '', int page = 1, int limit = 10}) async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       "${ApiUrlsConstant.getAllOrganizationsUrl}?page=$page&limit=$limit&searchTerm=$search",
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("getOrganizationList response: ${response.data}");
  //
  //       // List<OrganizationResponse> organizationList = (response.data as List)
  //       //     .map((e) => OrganizationResponse.fromJson(e as Map<String, dynamic>))
  //       //     .toList();
  //
  //       return DataSuccess(OrganizationByIdModel.fromJson(response.data));
  //     } else {
  //       AppLogger.logError(
  //           "getOrganizationList Error: ${response.statusCode} ${response
  //               .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     // final error = getErrorFromException(e);
  //     // AppLogger.logError("Dio Exception in createUser: $error");
  //     // return DataFailed(error: error, errorCode: e.response?.statusCode);
  //     AppLogger.log("getOrganizationList error code ${e.response?.statusCode
  //         .toString()}");
  //     throw (getErrorFromException(e));
  //   }
  // }

  @override
  Future<DataState<DashboardResponse>> getDashboard({String period = '7days'}) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dio.get(
        "${ApiUrlsConstant.dashboardUrl}?period=$period", // <-- Add query param
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("DashboardList response: ${response.data}");
        return DataSuccess(DashboardResponse.fromJson(response.data));
      } else {
        AppLogger.logError("DashboardList Error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("DashboardList error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }


  // @override
  // Future<DataState<DashboardResponse>> getDashboard() async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       ApiUrlsConstant.dashboardUrl,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("DashboardList response: ${response.data}");
  //
  //       // List<OrganizationResponse> organizationList = (response.data as List)
  //       //     .map((e) => OrganizationResponse.fromJson(e as Map<String, dynamic>))
  //       //     .toList();
  //
  //       return DataSuccess(DashboardResponse.fromJson(response.data));
  //     } else {
  //       AppLogger.logError(
  //           "DashboardList Error: ${response.statusCode} ${response
  //               .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     // final error = getErrorFromException(e);
  //     // AppLogger.logError("Dio Exception in createUser: $error");
  //     // return DataFailed(error: error, errorCode: e.response?.statusCode);
  //     AppLogger.log(
  //         "DashboardList error code ${e.response?.statusCode.toString()}");
  //     throw (getErrorFromException(e));
  //   }
  // }

  // @override
  // Future<DataState<AssetResponse>> getAssetList() async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       ApiUrlsConstant.assetListUrl,
  //       // Ensure this URL is defined in your constants
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'application/json',
  //           'Authorization': "Bearer $accessToken",
  //         },
  //       ),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("AssetList response: ${response.data}");
  //
  //       return DataSuccess(AssetResponse.fromJson(response.data));
  //     } else {
  //       AppLogger.logError("AssetList Error: ${response.statusCode} ${response
  //           .statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log(
  //         "AssetList error code ${e.response?.statusCode.toString()}");
  //     throw getErrorFromException(e);
  //   }
  // }

  @override
  Future<DataState<AssetResponse>> getAssetList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    //String? selectedDate,
  }) async
  {
    String accessToken = SharedPreference.accessToken();

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
      if (createdFrom != null) 'from_date': createdFrom,
      if (createdTo != null) 'to_date': createdTo,
      //if (selectedDate != null) 'selectedDate': selectedDate,
      // if (startDate != null) 'startDate': startDate,
      // if (endDate != null) 'endDate': endDate,
      // if (orgId != null) 'organizationId': orgId,
    };

    final uri = Uri.parse(ApiUrlsConstant.assetListUrl).replace(queryParameters: queryParams);

    try {
      final response = await dio.get(
        uri.toString(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );
      // final response = await dio.get(
      //   "${ApiUrlsConstant.assetListUrl}?page=$page&limit=$limit&searchTerm=$search",
      //   options: Options(
      //     headers: {
      //       'Content-Type': 'application/json',
      //       'Authorization': "Bearer $accessToken",
      //     },
      //   ),
      // );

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

  @override
  Future<DataState<StandardDeleteResponse>> bulkDeleteAssets(List<String> ids) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        ApiUrlsConstant.bulkDeleteAssetsUrl, // Make sure this URL is defined
        data: {'ids': ids},
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Assets deleted successfully");
        return const DataSuccess(null);
      } else {
        AppLogger.logError(
            "Bulk delete assets error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Bulk delete assets error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> bulkDeleteBranches(List<String> ids) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        ApiUrlsConstant.bulkDeleteBranchesUrl, // Make sure this URL is defined
        data: {'ids': ids},
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Branches deleted successfully");
        return const DataSuccess(null);
      } else {
        AppLogger.logError(
            "Bulk delete branches error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("Bulk delete branches error code ${e.response?.statusCode
          .toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> bulkDeleteDepartments(List<String> ids) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        ApiUrlsConstant.bulkDeleteDepartmentsUrl,
        // Make sure this URL is defined
        data: {'ids': ids},
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Departments deleted successfully");
        return const DataSuccess(null);
      } else {
        AppLogger.logError(
            "Bulk delete departments error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("Bulk delete departments error code ${e.response?.statusCode
          .toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> bulkDeleteOrganizations(List<String> ids) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        ApiUrlsConstant.bulkDeleteOrganizationsUrl,
        // Make sure this URL is defined
        data: {'ids': ids},
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Organizations deleted successfully");
        return const DataSuccess(null);
      } else {
        AppLogger.logError(
            "Bulk delete organizations error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Bulk delete organizations error code ${e.response?.statusCode
              .toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> bulkDeleteUsers(List<String> ids) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        ApiUrlsConstant.bulkDeleteUsersUrl, // Make sure this URL is defined
        data: {'ids': ids},
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Users deleted successfully");
        return const DataSuccess(null);
      } else {
        AppLogger.logError(
            "Bulk delete users error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Bulk delete users error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> deleteAssetById(String id, DeleteAssetRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        "${ApiUrlsConstant.deleteAssetByIdUrl}/$id",
        // Assuming endpoint is /assets/:id
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Asset deleted successfully");
        return DataSuccess(StandardDeleteResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Delete asset error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Delete asset error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> deleteBranchById(String id) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        "${ApiUrlsConstant.deleteBranchByIdUrl}/$id",
        // Assuming endpoint is /branches/:id
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Branch deleted successfully");
        // return const DataSuccess(null);
        return DataSuccess(StandardDeleteResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Delete branch error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Delete branch error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> deleteDepartmentById(String id) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        "${ApiUrlsConstant.deleteDepartmentByIdUrl}/$id",
        // Assuming endpoint is /departments/:id
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Department deleted successfully");
        return DataSuccess(StandardDeleteResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Delete department error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Delete department error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<StandardDeleteResponse>> deleteOrganizationById(String id) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        "${ApiUrlsConstant.deleteOrganizationByIdUrl}/$id",
        // Assuming endpoint is /organizations/:id
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Organization deleted successfully");
        // return const DataSuccess(null);
        return DataSuccess(StandardDeleteResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Delete organization error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("Delete organization error code ${e.response?.statusCode
          .toString()}");
      throw (getErrorFromException(e));
    }
  }


  @override
  Future<DataState<StandardDeleteResponse>> deleteUserById(String id) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        "${ApiUrlsConstant.getCreateUserUrl}/$id",
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("User deleted successfully");
        return DataSuccess(StandardDeleteResponse.fromJson(response.data));
      } else {
        AppLogger.logError("Delete user error: ${response.statusCode} ${response
            .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Delete user error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<UpdateAssetResponse>> updateAssetById(String id, StandardAssetRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.put(
        "${ApiUrlsConstant.updateAssetByIdUrl}/$id",
        // Make sure this URL is defined
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Asset updated successfully");
        return DataSuccess(UpdateAssetResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Update asset error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Update asset error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<UpdateBranchResponse>> updateBranchById(String id, UpdateBranchRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.put(
        "${ApiUrlsConstant.updateBranchByIdUrl}/$id",
        // Make sure this URL is defined
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Branch updated successfully");
        return DataSuccess(UpdateBranchResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Update branch error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Update branch error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<UpdateDepartmentResponse>> updateDepartmentById(String id, UpdateDepartmentRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.put(
        "${ApiUrlsConstant.updateDepartmentByIdUrl}/$id",
        // Make sure this URL is defined
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Department updated successfully");
        //return const DataSuccess(null);
        return DataSuccess(UpdateDepartmentResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Update department error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Update department error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<UpdateOrganizationResponse>> updateOrganizationById(String id, StandardOrganizationRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.put(
        "${ApiUrlsConstant.updateOrganizationByIdUrl}/$id",
        // Make sure this URL is defined
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("Organization updated successfully");
         return DataSuccess(UpdateOrganizationResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Update organization error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("Update organization error code ${e.response?.statusCode
          .toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<UpdateUserResponse>> updateUserById(String id, StandardUserRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.put(
        "${ApiUrlsConstant.updateUserByIdUrl}/$id",
        // Make sure this URL is defined
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        AppLogger.log("User updated successfully");
        return DataSuccess(UpdateUserResponse.fromJson(response.data));
      } else {
        AppLogger.logError("Update user error: ${response.statusCode} ${response
            .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Update user error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<CreateAssetResponse>> createAsset(CreateAssetRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.post(
        ApiUrlsConstant.createAssetUrl,
        // Make sure this URL is defined in your constants
        data: data,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.log("Asset created successfully");
        // return const DataSuccess(null);
        final parsed = CreateAssetResponse.fromJson(response.data);
        return DataSuccess(parsed);
      } else {
        AppLogger.logError(
            "Create asset error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Create asset error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<CreateBranchResponse>> createBranch(CreateBranchRequestModel data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.post(
        ApiUrlsConstant.createBranchUrl, // Make sure this URL is defined
        data: data,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.log("Branch created successfully");
        return DataSuccess(CreateBranchResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Create branch error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Create branch error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<void>> createBulkUserByExcelFile(String filePath) async {
    String accessToken = SharedPreference.accessToken();
    try {
      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });

      final response = await dioClient.post(
        ApiUrlsConstant.createBulkUserByExcelFileUrl,
        // Make sure this URL is defined
        data: formData,
        options: Options(headers: {
          'Content-Type': 'multipart/form-data',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.log("Bulk users created successfully");
        return const DataSuccess(null);
      } else {
        AppLogger.logError(
            "Bulk create users error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Bulk create users error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<CreateDepartmentResponse>> createDepartment(CreateDepartmentRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.post(
        ApiUrlsConstant.createDepartmentUrl, // Make sure this URL is defined
        data: data,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.log("Department created successfully");
        return DataSuccess(CreateDepartmentResponse.fromJson(response.data));
      } else {
        AppLogger.logError(
            "Create department error: ${response.statusCode} ${response
                .statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log(
          "Create department error code ${e.response?.statusCode.toString()}");
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<CreateOrganizationResponse>> createOrganization(StandardOrganizationRequest data) async {
    String accessToken = SharedPreference.accessToken();
    String url = ApiUrlsConstant.createOrganizationUrl;

    try {
      final response = await dioClient.post(
        url,
        data: data,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': "Bearer $accessToken",
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.log("Organization created successfully: ${response.data}");

        final createOrgResponse = CreateOrganizationResponse.fromJson(response.data);
        return DataSuccess(createOrgResponse);
      } else {
        AppLogger.logError(
          "Create organization error: ${response.statusCode} ${response.statusMessage}",
        );
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("Create organization Dio error: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }


  @override
  Future<DataState<List<int>>> downloadExcelTemplate() {
    // TODO: implement downloadExcelTemplate
    throw UnimplementedError();
  }

  @override
  Future<DataState<BranchByIdModel>> getBranchById(String id) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getBranchByIdUrl}/$id";

    try {
      final response = await dioClient.get(
        url,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': "Bearer $accessToken",
          },
        ),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get branchById response: ${response.data}");

        final branchResponse = BranchByIdModel.fromJson(response.data);
        return DataSuccess(branchResponse);
      } else {
        AppLogger.logError(
          "get branchById Error: ${response.statusCode} ${response.statusMessage}",
        );
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("branchById error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }


  @override
  Future<DataState<DepartmentByIdModel>> getDepartmentById(String id) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getDepartmentByIdUrl}/$id";

    try {
      final response = await dioClient.get(
        url,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': "Bearer $accessToken",
          },
        ),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get departmentById response: ${response.data}");

        final departmentResponse = DepartmentByIdModel.fromJson(response.data);
        return DataSuccess(departmentResponse);
      } else {
        AppLogger.logError(
          "get departmentById Error: ${response.statusCode} ${response.statusMessage}",
        );
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("departmentById error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }


  @override
  Future<DataState<FetchOrganizationById>> getOrganizationById(String id) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getOrganizationByIdUrl}/$id";

    try {
      final response = await dioClient.get(
        url,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': "Bearer $accessToken",
          },
        ),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get organizationById response: ${response.data}");

        final organizationResponse = FetchOrganizationById.fromJson(response.data);
        return DataSuccess(organizationResponse);
      } else {
        AppLogger.logError(
          "get organizationById Error: ${response.statusCode} ${response.statusMessage}",
        );
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("organizationById error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }


  @override
  Future<DataState<UserListModel>> getUserById(String id) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.userByIdUrl}/$id";

    try {
      final response = await dioClient.get(
        url,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': "Bearer $accessToken",
          },
        ),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get userById response: ${response.data}");

        final userResponse = UserListModel.fromJson(response.data['data']['user']);
        return DataSuccess(userResponse);
      } else {
        AppLogger.logError(
          "get userById Error: ${response.statusCode} ${response.statusMessage}",
        );
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("userById error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }

  // @override
  // Future<DataState<UserListResponse>> getAllUsers() async {
  //   String accessToken = SharedPreference.accessToken();
  //   String url = ApiUrlsConstant.getAllUsersUrl;
  //
  //   try {
  //     final response = await dioClient.get(
  //       url,
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'application/json',
  //           'Authorization': "Bearer $accessToken",
  //         },
  //       ),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get allUsers response: ${response.data}");
  //
  //       final usersResponse = UserListResponse.fromJson(response.data);
  //       return DataSuccess(usersResponse);
  //     } else {
  //       AppLogger.logError(
  //         "get allUsers Error: ${response.statusCode} ${response.statusMessage}",
  //       );
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log("allUsers error code: ${e.response?.statusCode}");
  //     throw getErrorFromException(e);
  //   }
  // }


  @override
  Future<DataState<AssetAssignmentsResponse>> getAssignAssetList({String? search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async
  {
    String accessToken = SharedPreference.accessToken();

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
      if (createdFrom != null) 'from_date': createdFrom,
      if (createdTo != null) 'to_date': createdTo,
      //if (selectedDate != null) 'selectedDate': selectedDate,
      // if (startDate != null) 'startDate': startDate,
      // if (endDate != null) 'endDate': endDate,
      // if (orgId != null) 'organizationId': orgId,
    };

    final uri = Uri.parse(ApiUrlsConstant.getAllAssignAssetUrl).replace(queryParameters: queryParams);
    try {
      final response = await dio.get(
        uri.toString(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );
      if (response.statusCode == 200) {
        AppLogger.log("GetAllAssignAssets response: ${response.data}");
        return DataSuccess(AssetAssignmentsResponse.fromJson(response.data));
      } else {
        return DataFailed(
          error: response.data['message'],
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw (getErrorFromException(e));
    }
  }

  // @override
  // Future<DataState<UpdateAssignAssetResponse>> getAssignAssetById(String id) async {
  //   String accessToken = SharedPreference.accessToken();
  //   try {
  //     final response = await dio.get(
  //       "${ApiUrlsConstant.getAssignAssetByIdUrl}/$id",
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //     if (response.statusCode == 200) {
  //       AppLogger.log("GetAssignAssetById response: ${response.data}");
  //       return DataSuccess(UpdateAssignAssetResponse.fromJson(response.data));
  //     } else {
  //       return DataFailed(
  //         error: response.data['message'],
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     throw (getErrorFromException(e));
  //   }
  // }

  @override
  Future<DataState<AssignAssetResponse>> createAssignAsset(AssignAssetRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.post(
        ApiUrlsConstant.getAllAssignAssetUrl,
        data: data,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return DataSuccess(AssignAssetResponse.fromJson(response.data));
      } else {
        return DataFailed(
          error: response.data['message'],
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<UpdateAssignAssetResponse>> updateAssignAssetById(String id, UpdateAssignAssetRequest data) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.put(
        "${ApiUrlsConstant.assignAssetUrl}/$id",
        data: data.toJson(),
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        return DataSuccess(UpdateAssignAssetResponse.fromJson(response.data));
      } else {
        return DataFailed(
          error: response.data['message'],
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw (getErrorFromException(e));
    }
  }

  @override
  Future<DataState<DeleteAssignAssetResponse>> deleteAssignAssetById(String id) async {
    String accessToken = SharedPreference.accessToken();
    try {
      final response = await dioClient.delete(
        "${ApiUrlsConstant.getAssignAssetUrl}/$id",
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        return DataSuccess(DeleteAssignAssetResponse.fromJson(response.data));
      } else {
        return DataFailed(
          error: response.data['message'],
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw (getErrorFromException(e));
    }
  }



  @override
  Future<DataState<AssetsResponse>> getAssetsByDepartmentId(
      String departmentId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getAssignAssetUrl}/$departmentId/assets";

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
    };

    try {
      final response = await dioClient.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get assetsByDepartmentId response: ${response.data}");
        final assetsResponse = AssetsResponse.fromJson(response.data);
        return DataSuccess(assetsResponse);
      } else {
        AppLogger.logError("get assetsByDepartmentId error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("getAssetsByDepartmentId error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }

  // @override
  // Future<DataState<AssetsResponse>> getAssetsByDepartmentId(String departmentId) async {
  //   String accessToken = SharedPreference.accessToken();
  //   String url = "${ApiUrlsConstant.getAssignAssetUrl}/$departmentId/assets";
  //
  //   try {
  //     final response = await dioClient.get(
  //       url,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get assetsByDepartmentId response: ${response.data}");
  //
  //       final assetsResponse = AssetsResponse.fromJson(response.data);
  //       return DataSuccess(assetsResponse);
  //     } else {
  //       AppLogger.logError("get assetsByDepartmentId error: ${response.statusCode} ${response.statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log("getAssetsByDepartmentId error code: ${e.response?.statusCode}");
  //     throw getErrorFromException(e);
  //   }
  // }

  @override
  Future<DataState<UsersResponse>> getUserByDepartmentId(
      String departmentId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async {
    String accessToken = SharedPreference.accessToken();
    String url = "${ApiUrlsConstant.getAssignAssetUrl}/$departmentId/users";

    final queryParams = {
      'page': '$page',
      'limit': '$limit',
      'searchTerm': search,
    };

    try {
      final response = await dioClient.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $accessToken",
        }),
      );

      if (response.statusCode == 200) {
        AppLogger.log("get userList by departmentId response: ${response.data}");

        final usersResponse = UsersResponse.fromJson(response.data);
        return DataSuccess(usersResponse);
      } else {
        AppLogger.logError("get userList by departmentId error: ${response.statusCode} ${response.statusMessage}");
        return DataFailed(
          error: response.data['message'] ?? AppString.defaultErrorMessage,
          errorCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.log("getUserByDepartmentId error code: ${e.response?.statusCode}");
      throw getErrorFromException(e);
    }
  }


// @override
  // Future<DataState<UsersResponse>> getUserByDepartmentId(String departmentId) async {
  //   String accessToken = SharedPreference.accessToken();
  //   String url = "${ApiUrlsConstant.getAssignAssetUrl}/$departmentId/users";
  //
  //   try {
  //     final response = await dioClient.get(
  //       url,
  //       options: Options(headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer $accessToken",
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       AppLogger.log("get userList by departmentId response: ${response.data}");
  //
  //       final usersResponse = UsersResponse.fromJson(response.data);
  //       return DataSuccess(usersResponse);
  //     } else {
  //       AppLogger.logError("get userList error: ${response.statusCode} ${response.statusMessage}");
  //       return DataFailed(
  //         error: response.data['message'] ?? AppString.defaultErrorMessage,
  //         errorCode: response.statusCode,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     AppLogger.log("getUserByDepartmentId error code: ${e.response?.statusCode}");
  //     throw getErrorFromException(e);
  //   }
  // }
  //


}
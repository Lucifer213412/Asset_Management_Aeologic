import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/user/update_user/update_user_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';


class UserService {
  final AppRepository appRepository = AppRepository();

  // Simulated user list
  // static final List<user.DummyUserModel> _dummyUsers = [
  //   user.DummyUserModel(
  //     id: 1,
  //     userName: 'John Doe',
  //     email: 'john@example.com',
  //     phone: '1234567890',
  //     password: 'password123',
  //     organizationId: 1,
  //     branchId: 1,
  //     departmentId: 1,
  //     userType: 'Admin',
  //     status: 'Active',
  //   ),
  //   user.DummyUserModel(
  //     id: 2,
  //     userName: 'Jane Smith',
  //     email: 'jane@example.com',
  //     phone: '0987654321',
  //     password: 'secret321',
  //     organizationId: 2,
  //     branchId: 3,
  //     departmentId: 3,
  //     userType: 'User',
  //     status: 'Inactive',
  //   ),
  // ];
  //
  //
  // static Future<List<user.DummyUserModel>> fetchUsers() async {
  //   await Future.delayed(const Duration(milliseconds: 800)); // Simulate delay
  //   return List<user.DummyUserModel>.from(_dummyUsers);
  // }
  //
  // static Future<void> addUser(user.UserModel user) async {
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   _dummyUsers.add(user);
  // }

  // static Future<void> updateUser(user.DummyUserModel updatedUser) async {
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   final index = _dummyUsers.indexWhere((user) => user.id == updatedUser.id);
  //   if (index != -1) {
  //     _dummyUsers[index] = updatedUser;
  //   }

  //}
  // static Future<void> deleteUser(int id) async {
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   _dummyUsers.removeWhere((user) => user.id == id);
  // }

  static Future<List<String>> getUserTypes() async {
    return ['Super Admin', 'Admin', 'User'];
  }

  static Future<List<String>> getUserStatuses() async {
    return ['Active', 'Inactive'];
  }

  Future<CreateUserResponse?> createUser(StandardUserRequest data) async {
    try {
      final DataState<CreateUserResponse> result = await appRepository.createUser(data);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("createUser successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("createUser failed: ${result.error ?? 'Unknown error'}");

        // Show user-facing error based on known error types
        // showErrorSnackBar(
        //   message: result.data?.message ?? AppString.defaultErrorMessage,
        // );
        return CreateUserResponse(message:result.error );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in createUser: $e");
      showErrorSnackBar(message:e.toString());
      return null;
    }
    return CreateUserResponse();
  }

  // Future<List<UserListModel>> getUserList() async {
  //   try {
  //     final DataState<List<UserListModel>> result = await appRepository.getUserList();
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("createUser successful.");
  //       return result;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("createUser failed: ${result.error ?? 'Unknown error'}");
  //
  //       // Show user-facing error based on known error types
  //       showErrorSnackBar(
  //         message: result.data. ?? AppString.defaultErrorMessage,
  //       );
  //       return null;
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in createUser: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return null;
  //   }
  //   return CreateUserResponse();
  // }
  Future<UserListResponse?> getUserList({String search = '', int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) async {
    try {
      final DataState<UserListResponse> result = await appRepository.getUserList(search: search, page: page, limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
      );

      if (result is DataSuccess && result.data != null) {
        final users = result.data?.data?.users ?? [];
        AppLogger.log("getUserList successful. Users count: ${users.length}");
        return  result.data;
      } else if (result is DataFailed) {
        AppLogger.logError("getUserList failed: ${result.error ?? 'Unknown error'}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage,);
        return UserListResponse();
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getUserList: $e");
   //   showErrorSnackBar(message: AppString.defaultErrorMessage);
      return UserListResponse(message: e.toString());
    }

    return UserListResponse();
  }

  // Future<DepartmentResponseByBranchID> getDepartmentByBranchId(String branchId) async {
  //   try {
  //     final DataState<DepartmentResponseByBranchID> result =
  //     await appRepository.getDepartmentListByBranchID(branchId);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("Departments Fetched successful for branchId: $branchId.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("Departments Fetched failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return DepartmentResponseByBranchID(data: []);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getDepartmentByBranchId: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return DepartmentResponseByBranchID(message: AppString.defaultErrorMessage, data: []);
  //   }
  //
  //   return DepartmentResponseByBranchID(data: []);
  // }

  Future<DepartmentResponseByBranchID> getDepartmentByBranchId(
      String branchId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) async
  {
    try {
      final DataState<DepartmentResponseByBranchID> result =
      await appRepository.getDepartmentListByBranchID(
        branchId,
        search: search,
        page: page,
        limit: limit,
      );

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("Departments fetched successfully for branchId: $branchId.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("Fetching departments failed: ${result.error ?? 'Unknown error'}");

        showErrorSnackBar(
          message: result.error ?? AppString.defaultErrorMessage,
        );
        return DepartmentResponseByBranchID(
          success: false,
          message: result.error ?? AppString.defaultErrorMessage,
          data: DepartmentDataWrapper(departments: [], pagination: null),
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getDepartmentByBranchId: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return DepartmentResponseByBranchID(
        success: false,
        message: AppString.defaultErrorMessage,
        data: DepartmentDataWrapper(departments: [], pagination: null),
      );
    }

    return DepartmentResponseByBranchID(
      success: false,
      message: AppString.defaultErrorMessage,
      data: DepartmentDataWrapper(departments: [], pagination: null),
    );
  }


  // Future<DepartmentResponseByBranchID>  getDepartmentByBranchId(String branchId) async {
  //   try {
  //     final DataState<DepartmentResponseByBranchID> result =
  //     await appRepository.getDepartmentListByBranchID(branchId);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("Departments fetched successfully for branchId: $branchId.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("Fetching departments failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return DepartmentResponseByBranchID(
  //         success: false,
  //         message: result.error ?? AppString.defaultErrorMessage,
  //         data: DepartmentDataWrapper(departments: [], pagination: null),
  //       );
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getDepartmentByBranchId: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return DepartmentResponseByBranchID(
  //       success: false,
  //       message: AppString.defaultErrorMessage,
  //       data: DepartmentDataWrapper(departments: [], pagination: null),
  //     );
  //   }
  //
  //   return DepartmentResponseByBranchID(
  //     success: false,
  //     message: AppString.defaultErrorMessage,
  //     data: DepartmentDataWrapper(departments: [], pagination: null),
  //   );
  // }

  // Future<BranchResponseByOrgId> getBranchByOrgId(String orgId) async {
  //   try {
  //
  //     final DataState<BranchResponseByOrgId> result =
  //     await appRepository.getBranchListByOrgID(orgId);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getBranchByOrgId successful for orgId: $orgId.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getBranchByOrgId failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return BranchResponseByOrgId(data: []);
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getBranchByOrgId: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return BranchResponseByOrgId(message: AppString.defaultErrorMessage, data: []);
  //   }
  //
  //   return BranchResponseByOrgId(data: []);
  // }

  Future<BranchResponseByOrgId> getBranchListByOrgID(String orgId) async {
    try {
      final DataState<BranchResponseByOrgId> result = await appRepository.getBranchListByOrgID(orgId);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getBranchList successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getBranchList failed: ${result.error ?? 'Unknown error'}");

        showErrorSnackBar(
          message: result.error ?? AppString.defaultErrorMessage,
        );
        return BranchResponseByOrgId( );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getBranchList: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return BranchResponseByOrgId(message:e.toString(), );
    }

    return BranchResponseByOrgId();
  }


  // Future<BranchResponseByOrgId> getBranchByOrgId(String orgId) async {
  //   try {
  //     final DataState<BranchResponseByOrgId> result =
  //     await appRepository.getBranchListByOrgID(orgId);
  //
  //     if (result is DataSuccess && result.data != null) {
  //       AppLogger.log("getBranchByOrgId successful for orgId: $orgId.");
  //       return result.data!;
  //     } else if (result is DataFailed) {
  //       AppLogger.logError("getBranchByOrgId failed: ${result.error ?? 'Unknown error'}");
  //
  //       showErrorSnackBar(
  //         message: result.error ?? AppString.defaultErrorMessage,
  //       );
  //       return BranchResponseByOrgId(
  //         status: 400,
  //         success: false,
  //         message: result.error ?? AppString.defaultErrorMessage,
  //         data: BranchDataWrapper(branches: [], pagination: PaginationBranch()),
  //       );
  //     }
  //   } catch (e) {
  //     AppLogger.logError("Unexpected error in getBranchByOrgId: $e");
  //     showErrorSnackBar(message: AppString.defaultErrorMessage);
  //     return BranchResponseByOrgId(
  //       status: 500,
  //       success: false,
  //       message: AppString.defaultErrorMessage,
  //       data: BranchDataWrapper(branches: [], pagination: PaginationBranch()),
  //     );
  //   }
  //
  //   return BranchResponseByOrgId(
  //     status: 500,
  //     success: false,
  //     message: AppString.defaultErrorMessage,
  //     data: BranchDataWrapper(branches: [], pagination: PaginationBranch(
  //
  //     )),
  //   );
  // }

  Future<StandardDeleteResponse?> deleteUser(String id) async {
    try {
      final DataState<StandardDeleteResponse> result = await appRepository.deleteUserById(id);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("deleteUser successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("deleteUser failed: ${result.error ?? 'Unknown error'}");

        // Optional: Show user-facing error
        // showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);

        return StandardDeleteResponse(
          statusCode: result.errorCode ?? 500,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in deleteUser: $e");
      //showErrorSnackBar(message: e.toString());
      return StandardDeleteResponse(
        statusCode: 500,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }

  Future<UpdateUserResponse?> updateUserById(String id, StandardUserRequest request) async {
    try {
      final DataState<UpdateUserResponse> result = await appRepository.updateUserById(id, request);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("updateUser successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("updateUser failed: ${result.error ?? 'Unknown error'}");
        return UpdateUserResponse(
          statusCode: result.errorCode ?? 500,
          message: result.error ?? AppString.defaultErrorMessage,
          data: null,
        );
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in updateUserById: $e");

      return UpdateUserResponse(
        statusCode: 500,
        message: e.toString(),
        data: null,
      );
    }
    return null;
  }


  Future<UserListModel?> getUserById(String id) async {
    try {
      final result = await appRepository.getUserById(id);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("getUserById successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("getUserById failed: ${result.error}");
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in getUserById: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    }

    return null;
  }


}

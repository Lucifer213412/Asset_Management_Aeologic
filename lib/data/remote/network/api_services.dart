import 'dart:async';
import 'package:assest_managment/core/utils/data_state.dart';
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

abstract class ApiServices {
  Future<DataState<LoginResponse>> loginUser(
      String userEmailId, String password);
  Future<DataState<CreateUserResponse>> createUser(
      CreateUserRequest data);
  Future<DataState<List<UserListModel>>> getUserList();
  Future<DataState<OrganizationResponse>> getOrganizationList();
  Future<DataState<BranchResponse>> getBranchList();
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId); //
  Future<DataState<DepartmentResponse>> getDepartmentList();
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId); //
  Future<DataState<DashboardResponse>> getDashboard();
  Future<DataState<AssetResponse>> getAssetList();
}

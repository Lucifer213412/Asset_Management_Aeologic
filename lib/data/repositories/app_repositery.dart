
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/remote/network/api_impl.dart';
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

class AppRepository {
  final ApiImpl _apiImpl = ApiImpl();

  Future<DataState<LoginResponse>> loginUser(
          String userEmailId, String password, ) =>
      _apiImpl.loginUser(userEmailId, password);
  Future<DataState<CreateUserResponse>> createUser(CreateUserRequest data) => _apiImpl.createUser(data);
  Future<DataState<List<UserListModel>>> getUserList() => _apiImpl.getUserList();
  Future<DataState<BranchResponse>> getBranchList() => _apiImpl.getBranchList();
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId) => _apiImpl.getBranchListByOrgID(orgId);
  Future<DataState<DepartmentResponse>> getDepartmentList() => _apiImpl.getDepartmentList();
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId) => _apiImpl.getDepartmentListByBranchID(branchId);
  Future<DataState<OrganizationResponse>> getOrganizationList() => _apiImpl.getOrganizationList();
  Future<DataState<DashboardResponse>> getDashboard() => _apiImpl.getDashboard();
  Future<DataState<AssetResponse>> getAssetList() => _apiImpl.getAssetList();
}

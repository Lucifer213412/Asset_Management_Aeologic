import 'dart:async';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/domain/model/asset/asset_list_response_model.dart';
import 'package:assest_managment/domain/model/asset/create_asset_request_model.dart';
import 'package:assest_managment/domain/model/auth/log_in_response_model.dart';
import 'package:assest_managment/domain/model/branch/branch_by_id_model.dart';
import 'package:assest_managment/domain/model/branch/branch_by_orgid_model.dart';
import 'package:assest_managment/domain/model/branch/branch_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch_request_model.dart';
import 'package:assest_managment/domain/model/branch/create_branch_response_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch_request_model.dart';
import 'package:assest_managment/domain/model/dashboard/dashboard_model.dart';
import 'package:assest_managment/domain/model/department/create_department_request_model.dart';
import 'package:assest_managment/domain/model/department/create_department_response_model.dart';
import 'package:assest_managment/domain/model/department/department_by_branchid_model.dart';
import 'package:assest_managment/domain/model/department/department_by_id_model.dart';
import 'package:assest_managment/domain/model/department/department_model.dart';
import 'package:assest_managment/domain/model/organization/create_organization_model.dart';
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
import 'package:assest_managment/domain/model/organization/organization_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_request_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';

abstract class ApiServices {
  Future<DataState<LoginResponse>> loginUser(String userEmailId, String password);
  Future<DataState<CreateUserResponse>> createUser(CreateUserRequest data);
  Future<DataState<UserListResponse>> getUserList();
  Future<DataState<OrganizationResponse>> getOrganizationList();
  Future<DataState<BranchResponse>> getBranchList();
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId); //
  Future<DataState<DepartmentResponse>> getDepartmentList();
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId); //
  Future<DataState<DashboardResponse>> getDashboard();
  Future<DataState<AssetResponse>> getAssetList();


  Future<DataState<UserListModel>> getUserById(String id);
  Future<DataState<UserListResponse>> getAllUsers();
  Future<DataState<OrganizationByIdModel>> getOrganizationById(String id);
  Future<DataState<BranchByIdModel>> getBranchById(String id);
  Future<DataState<DepartmentByIdModel>> getDepartmentById(String id);

  //not able to understand !!
  Future<DataState<List<int>>> downloadExcelTemplate(); // For file download

  //Create APIs
  Future<DataState<void>> createBulkUserByExcelFile(String filePath);
  Future<DataState<CreateOrganizationResponse>> createOrganization(String organizationName);
  Future<DataState<CreateBranchResponse>> createBranch(CreateBranchRequestModel data);
  Future<DataState<CreateDepartmentResponse>> createDepartment(CreateDepartmentRequest data);
  Future<DataState<void>> createAsset(CreateAssetRequest data); //response file remaining



  //Update APIs
  Future<DataState<void>> updateUserById(String id,CreateUserRequest data);
  Future<DataState<void>> updateOrganizationById(String id,String organizationName);
  Future<DataState<void>> updateBranchById(String id, UpdateBranchRequest data);
  Future<DataState<void>> updateDepartmentById(String id, String departmentName);
  Future<DataState<void>> updateAssetById(String id, CreateAssetRequest data);



  //Delete APIs
  Future<DataState<void>> deleteUserById(String id);
  Future<DataState<void>> bulkDeleteUsers(List<String> ids);
  Future<DataState<void>> deleteOrganizationById(String id);
  Future<DataState<void>> bulkDeleteOrganizations(List<String> ids);
  Future<DataState<void>> deleteDepartmentById(String id);
  Future<DataState<void>> bulkDeleteDepartments(List<String> ids);
  Future<DataState<void>> deleteBranchById(String id);
  Future<DataState<void>> bulkDeleteBranches(List<String> ids);
  Future<DataState<void>> deleteAssetById(String id);
  Future<DataState<void>> bulkDeleteAssets(List<String> ids);
}

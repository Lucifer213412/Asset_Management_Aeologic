import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/remote/network/api_impl.dart';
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
import 'package:assest_managment/domain/model/standard_response/standard_delete_response_model.dart';
import 'package:assest_managment/domain/model/user/standardRequestModel/standard_user_request_model.dart';
import 'package:assest_managment/domain/model/user/create_user/create_user_response_model.dart';
import 'package:assest_managment/domain/model/user/getUser/user_list_model.dart';
import 'package:assest_managment/domain/model/user/update_user/update_user_response_model.dart';

class AppRepository {
  final ApiImpl _apiImpl = ApiImpl();

  // Auth
  Future<DataState<LoginResponse>> loginUser(String userEmailId, String password) =>
      _apiImpl.loginUser(userEmailId, password);

  // User
  Future<DataState<CreateUserResponse>> createUser(StandardUserRequest data) =>
      _apiImpl.createUser(data);
  Future<DataState<UserListResponse>> getUserList({String search = '', int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) => _apiImpl.getUserList(search: search, page: page, limit: limit,
    createdFrom: createdFrom,
    createdTo: createdTo,
    selectedDate: selectedDate,
  );
  // Future<DataState<UserListResponse>> getAllUsers() => _apiImpl.getAllUsers();
  Future<DataState<UserListModel>> getUserById(String id) =>
      _apiImpl.getUserById(id);
  Future<DataState<StandardDeleteResponse>> deleteUserById(String id) =>
      _apiImpl.deleteUserById(id);
  Future<DataState<void>> bulkDeleteUsers(List<String> ids) =>
      _apiImpl.bulkDeleteUsers(ids);
  Future<DataState<UpdateUserResponse>> updateUserById(String id, StandardUserRequest data) =>
      _apiImpl.updateUserById(id, data);
  Future<DataState<void>> createBulkUserByExcelFile(String filePath) =>
      _apiImpl.createBulkUserByExcelFile(filePath);

  // Branch
  // Future<DataState<BranchResponse>> getBranchList() => _apiImpl.getBranchList();
  Future<DataState<BranchResponse>> getBranchList({
    String search = '',
    int page = 1,
    int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) =>
      _apiImpl.getBranchList(
        search: search,
        page: page,
        limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
      );

  // Future<DataState<BranchResponse>> getBranchList({String search = '', int page = 1, int limit = 10}) =>
  //     _apiImpl.getBranchList(search: search, page: page, limit: limit);
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId, {String search = '',int page = 1, int limit = 10}) =>
      _apiImpl.getBranchListByOrgID(orgId,search: search, page: page, limit: limit);
  // Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId) =>
  //     _apiImpl.getBranchListByOrgID(orgId);
  Future<DataState<BranchByIdModel>> getBranchById(String id) =>
      _apiImpl.getBranchById(id);
  Future<DataState<CreateBranchResponse>> createBranch(CreateBranchRequestModel data) =>
      _apiImpl.createBranch(data);
  Future<DataState<StandardDeleteResponse>> deleteBranchById(String id) =>
      _apiImpl.deleteBranchById(id);
  Future<DataState<void>> bulkDeleteBranches(List<String> ids) =>
      _apiImpl.bulkDeleteBranches(ids);
  Future<DataState<UpdateBranchResponse>> updateBranchById(String id, UpdateBranchRequest data) =>
      _apiImpl.updateBranchById(id, data);

  // Department
  Future<DataState<DepartmentResponse>> getDepartmentList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) =>
      _apiImpl.getDepartmentList(search: search, page: page, limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
        // updatedFrom: updatedFrom,
        // updatedTo: updatedTo,
      );
  // Future<DataState<DepartmentResponse>> getDepartmentList() =>
  //     _apiImpl.getDepartmentList();
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(
      String branchId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) => _apiImpl.getDepartmentListByBranchID(branchId, search: search, page: page, limit: limit);
  // Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId) =>
  //     _apiImpl.getDepartmentListByBranchID(branchId);
  Future<DataState<DepartmentByIdModel>> getDepartmentById(String id) =>
      _apiImpl.getDepartmentById(id);
  Future<DataState<CreateDepartmentResponse>> createDepartment(CreateDepartmentRequest data) =>
      _apiImpl.createDepartment(data);
  Future<DataState<StandardDeleteResponse>> deleteDepartmentById(String id) =>
      _apiImpl.deleteDepartmentById(id);
  Future<DataState<void>> bulkDeleteDepartments(List<String> ids) =>
      _apiImpl.bulkDeleteDepartments(ids);
  Future<DataState<UpdateDepartmentResponse>> updateDepartmentById(String id, UpdateDepartmentRequest data) =>
      _apiImpl.updateDepartmentById(id, data);

  // Organization
  Future<DataState<OrganizationByIdModel>> getOrganizationList({
    String search = '',
    int page = 1,
    int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
    // String? updatedFrom,
    // String? updatedTo,
  }) =>
      _apiImpl.getOrganizationList(
        search: search,
        page: page,
        limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        selectedDate: selectedDate,
        // updatedFrom: updatedFrom,
        // updatedTo: updatedTo,
      );
  // Future<DataState<OrganizationByIdModel>> getOrganizationList({String search = '',int page = 1, int limit = 10}) =>
  //     _apiImpl.getOrganizationList(search: search,page: page, limit: limit);
  Future<DataState<FetchOrganizationById>> getOrganizationById(String id) =>
      _apiImpl.getOrganizationById(id);
  Future<DataState<CreateOrganizationResponse>> createOrganization(StandardOrganizationRequest data) =>
      _apiImpl.createOrganization(data);
  Future<DataState<StandardDeleteResponse>> deleteOrganizationById(String id) =>
      _apiImpl.deleteOrganizationById(id);
  Future<DataState<void>> bulkDeleteOrganizations(List<String> ids) =>
      _apiImpl.bulkDeleteOrganizations(ids);
  Future<DataState<UpdateOrganizationResponse>> updateOrganizationById(String id, StandardOrganizationRequest data) =>
      _apiImpl.updateOrganizationById(id, data);

  // Asset
  // Future<DataState<AssetResponse>> getAssetList() => _apiImpl.getAssetList();
  Future<DataState<AssetResponse>> getAssetList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    //String? selectedDate,
    // String? updatedFrom,
    // String? updatedTo,
  }) =>
      _apiImpl.getAssetList(search: search,page: page, limit: limit,
        createdFrom: createdFrom,
        createdTo: createdTo,
        //selectedDate: selectedDate,
        // updatedFrom: updatedFrom,
        // updatedTo: updatedTo,
      );
  Future<DataState<CreateAssetResponse>> createAsset(CreateAssetRequest data) =>
      _apiImpl.createAsset(data);
  Future<DataState<StandardDeleteResponse>> deleteAssetById(String id, DeleteAssetRequest data) =>
      _apiImpl.deleteAssetById(id, data);
  Future<DataState<void>> bulkDeleteAssets(List<String> ids) =>
      _apiImpl.bulkDeleteAssets(ids);
  Future<DataState<UpdateAssetResponse>> updateAssetById(String id, StandardAssetRequest data) =>
      _apiImpl.updateAssetById(id, data);


  //AssignAsset
  Future<DataState<AssetAssignmentsResponse>> getAssignAssetList({String? search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  }) => _apiImpl.getAssignAssetList(search: search, page: page, limit: limit,
    createdFrom: createdFrom,
    createdTo: createdTo,
    selectedDate: selectedDate,
  );
  Future<DataState<AssignAssetResponse>> createAssignAsset(AssignAssetRequest data) =>
      _apiImpl.createAssignAsset(data);
  Future<DataState<DeleteAssignAssetResponse>> deleteAssignAssetById(String id) =>
      _apiImpl.deleteAssignAssetById(id);
  // Future<DataState<void>> bulkDeleteAssignAssets(List<String> ids) =>
  //     _apiImpl.bulkDeleteAssignAssets(ids);
  Future<DataState<UpdateAssignAssetResponse>> updateAssignAssetById(String id, UpdateAssignAssetRequest data) =>
      _apiImpl.updateAssignAssetById(id, data);


  // Dashboard
  Future<DataState<DashboardResponse>> getDashboard({String period = '7days'}) => _apiImpl.getDashboard(period: period);

  //Future<DataState<DashboardResponse>> getDashboard() => _apiImpl.getDashboard();

  // Other
  Future<DataState<List<int>>> downloadExcelTemplate() =>
      _apiImpl.downloadExcelTemplate();

  //AssignAsset
  Future<DataState<AssetsResponse>> getAssetsByDepartmentId(
      String departmentId, {
        String search = '',
        int page = 1,
        int limit = 10,
      }) =>
      _apiImpl.getAssetsByDepartmentId(
        departmentId,
        search: search,
        page: page,
        limit: limit,
      );

  @override
  Future<DataState<UsersResponse>> getUserByDepartmentId(String departmentId, {
    String search = '',
    int page = 1,
    int limit = 10,
  }) =>
      _apiImpl.getUserByDepartmentId(departmentId,
        search: search,
        page: page,
        limit: limit,
      );



}
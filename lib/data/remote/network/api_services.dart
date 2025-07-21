import 'dart:async';
import 'package:assest_managment/core/utils/data_state.dart';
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

abstract class ApiServices {
  Future<DataState<LoginResponse>> loginUser(String userEmailId, String password);
  Future<DataState<CreateUserResponse>> createUser(StandardUserRequest data);
  Future<DataState<UserListResponse>> getUserList({String search = '', int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  });
  Future<DataState<OrganizationByIdModel>> getOrganizationList({
    String search = '',
    int page = 1,
    int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
    // String? updatedFrom,
    // String? updatedTo,
  });
  // Future<DataState<OrganizationByIdModel>> getOrganizationList({String search = '',int page = 1, int limit = 10});
  // Future<DataState<BranchResponse>> getBranchList();
  Future<DataState<BranchResponse>> getBranchList({
    String search,
    int page,
    int limit,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  });

  // Future<DataState<BranchResponse>> getBranchList({String search,int page = 1, int limit = 10});
  Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId, {String search,int page = 1, int limit = 10});
  // Future<DataState<BranchResponseByOrgId>> getBranchListByOrgID(String orgId); //
  //Future<DataState<DepartmentResponse>> getDepartmentList();
  Future<DataState<DepartmentResponse>> getDepartmentList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  });
  // Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(String branchId);
  Future<DataState<DepartmentResponseByBranchID>> getDepartmentListByBranchID(
      String branchId, {
        String search = '',
        int page = 1,
        int limit = 10,
      });
  Future<DataState<DashboardResponse>> getDashboard({String period});
  // Future<DataState<DashboardResponse>> getDashboard();
  // Future<DataState<AssetResponse>> getAssetList();
  Future<DataState<AssetResponse>> getAssetList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    //String? selectedDate,
  });

  Future<DataState<AssetAssignmentsResponse>> getAssignAssetList({String search = '',int page = 1, int limit = 10,
    String? createdFrom,
    String? createdTo,
    String? selectedDate,
  });


  Future<DataState<UserListModel>> getUserById(String id);
  //Future<DataState<UserListResponse>> getAllUsers();
  Future<DataState<FetchOrganizationById>> getOrganizationById(String id);
  Future<DataState<BranchByIdModel>> getBranchById(String id);
  Future<DataState<DepartmentByIdModel>> getDepartmentById(String id);

  //not able to understand !!
  Future<DataState<List<int>>> downloadExcelTemplate(); // For file download

  //Create APIs
  Future<DataState<void>> createBulkUserByExcelFile(String filePath);
  Future<DataState<CreateOrganizationResponse>> createOrganization(StandardOrganizationRequest data);
  Future<DataState<CreateBranchResponse>> createBranch(CreateBranchRequestModel data);
  Future<DataState<CreateDepartmentResponse>> createDepartment(CreateDepartmentRequest data);
  Future<DataState<CreateAssetResponse>> createAsset(CreateAssetRequest data);
  Future<DataState<AssignAssetResponse>> createAssignAsset(AssignAssetRequest data);

  //Update APIs
  Future<DataState<UpdateUserResponse>> updateUserById(String id,StandardUserRequest data);
  Future<DataState<UpdateOrganizationResponse>> updateOrganizationById(String id,StandardOrganizationRequest data);
  Future<DataState<UpdateBranchResponse>> updateBranchById(String id, UpdateBranchRequest data);
  Future<DataState<UpdateDepartmentResponse>> updateDepartmentById(String id, UpdateDepartmentRequest data);
  Future<DataState<UpdateAssetResponse>> updateAssetById(String id, StandardAssetRequest data);
  Future<DataState<UpdateAssignAssetResponse>> updateAssignAssetById(String id, UpdateAssignAssetRequest data);



  //Delete APIs
  Future<DataState<StandardDeleteResponse>> deleteUserById(String id);
  Future<DataState<StandardDeleteResponse>> bulkDeleteUsers(List<String> ids);
  Future<DataState<StandardDeleteResponse>> deleteOrganizationById(String id);
  Future<DataState<StandardDeleteResponse>> bulkDeleteOrganizations(List<String> ids);
  Future<DataState<StandardDeleteResponse>> deleteDepartmentById(String id);
  Future<DataState<StandardDeleteResponse>> bulkDeleteDepartments(List<String> ids);
  Future<DataState<StandardDeleteResponse>> deleteBranchById(String id);
  Future<DataState<StandardDeleteResponse>> bulkDeleteBranches(List<String> ids);
  Future<DataState<StandardDeleteResponse>> deleteAssetById(String id,DeleteAssetRequest data);
  Future<DataState<StandardDeleteResponse>> bulkDeleteAssets(List<String> ids);
  Future<DataState<DeleteAssignAssetResponse>> deleteAssignAssetById(String id);


  //Assign Asset
  // Future<DataState<AssetsResponse>> getAssetsByDepartmentId(String departmentId);
  Future<DataState<AssetsResponse>> getAssetsByDepartmentId(
      String departmentId, {
        String search,
        int page,
        int limit,
      });
  Future<DataState<UsersResponse>> getUserByDepartmentId(String departmentId ,{
    String search,
    int page,
    int limit,
  });

}

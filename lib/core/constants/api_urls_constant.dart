class ApiUrlsConstant {
  static String baseUrl =
      ///localServer
      "https://us-central1-asset-management-83e3b.cloudfunctions.net/ams_api/api/v1";


  static String logInUrl = "/auth/login";
  static String getCreateUserUrl = "/users";
  static String getDepartmentByBranchIdUrl = "/department"; //
  static String getBranchesByOrgIdUrl = "/branch"; //
  static String getAllDepartmentsUrl = "/department/getAllDepartments";
  static String getAllBranchesUrl = "/branch/getAllBranches";
  static String getAllOrganizationsUrl = "/organization/getAllOrganizations";
  static String logOutUrl = "/logout";
  static String dashboardUrl = "/dashBoard/counts";
  static String assetListUrl = "/asset/getAllAssets";

  static String getAllUsersUrl = "/users/";
  static String userByIdUrl = "/users/";
  static String getOrganizationByIdUrl = "/organization/";
  static String getBranchByIdUrl = "/branch/";
  static String getDepartmentByIdUrl = "/department/";

  //Not completed apis
  static String downloadExcelTemplateUrl = "/users/download-excel-template";


  //Create Apis
  static String createBulkUserByExcelFileUrl = "/users/upload-excel";
  static String createOrganizationUrl = "/organization/createOrganization";
  static String createBranchUrl = "/branch/createBranch";
  static String createDepartmentUrl = "/department/createDepartment";
  static String createAssetUrl = "/asset/createAsset";

  //update apis
  static String updateUserByIdUrl = "/users/";
  static String updateOrganizationByIdUrl = "/organization/";
  static String updateBranchByIdUrl = "/branch/";
  static String updateDepartmentByIdUrl = "/department/";
  static String updateAssetByIdUrl = "/asset/";

  //delete apis
  //static String deleteUserByIdUrl = "/users/";
  static String bulkDeleteUsersUrl = "/users/bulk-delete";
  static String deleteOrganizationByIdUrl = "/organization/";
  static String bulkDeleteOrganizationsUrl = "/organization/bulk-delete";
  static String deleteDepartmentByIdUrl = "/department/";
  static String bulkDeleteDepartmentsUrl = "/department/bulk-delete";
  static String deleteBranchByIdUrl = "/branch/";
  static String bulkDeleteBranchesUrl = "/branch/bulk-delete";
  static String deleteAssetByIdUrl = "/asset/";
  static String bulkDeleteAssetsUrl = "/asset/bulk-delete";

  static String getAllAssignAssetUrl="/assignAsset/asset-assignments";

  static String assignAssetUrl="/assignAsset/asset-assignments";

  static String getAssetsByDepartmentIdUrl = "/assignAsset";


}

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
}

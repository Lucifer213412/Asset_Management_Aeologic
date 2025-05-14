class ApiUrlsConstant {
  static String baseUrl =
      ///localServer
      "http://ec2-3-93-185-33.compute-1.amazonaws.com:3000/api/v1";


  static String logInUrl = "/auth/login";
  static String getCreateUserUrl = "/users";
  static String getDepartmentListUrl = "/users";
  static String getBranchesUrl = "/users";
  static String getAllDepartmentsUrl = "/department/getAllDepartments";
  static String getAllBranchesUrl = "/branch/getAllBranches";
  static String getAllOrganizationsUrl = "/organization/getAllOrganizations";
  static String logOutUrl = "/logout";
  static String dashboardUrl = "/dashBoard/counts";
}

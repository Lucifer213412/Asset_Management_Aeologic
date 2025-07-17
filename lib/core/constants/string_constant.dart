class AppString {
///loginModule
  static const String password = 'Password';
  static const String email = 'Email ID';
  static const String login = 'Login';
  static const String enterEmail = 'Enter Email';
  static const String enterPassword = 'Enter Password';
///homeModule
  static const String home = 'Home';
  static const String id = 'ID:';
  static const String dashboard = 'Dashboard';
  static const String assetOverview = "Asset Overview";
///organizationModule
  static const String organization = 'Organization';
  static const String organizationDetails = 'Organization Details';
  static const String organizations = 'Organizations';
  static const String nameOrganization = 'Organization Name';
  static const String editOrganization = 'Edit Organization';
  static const String newOrganization = 'New Organization';
  static const String addOrganization = 'Add Organization';
  static const String selectOrganization = 'Select Organization';
  static const String noOrganization = 'No organization available';
  static const String pleaseSelectOrganization = "Please select organization";
  ///branchModule
  static const String branch = 'Branch';
  static const String branches = 'Branches';
  static const String branchId = 'Branch ID:';
  static const String nameBranch = 'Branch Name';
  static const String editBranch = 'Edit Branch';
  static const String addBranch= 'Add Branch';
  static const String newBranch= 'New Branch';
  static const String selectBranch = 'Select Branch';
  static const String filterBranches = 'Filter Branches';
  static const String location = 'Location';
  static const String noBranch = 'No branch available';
  static const String pleaseSelectBranch = "Please select branch";
  static const String noBranches = "No branches in selected organization";
  static const String state = 'State';
  static const String city = 'City';


  ///departmentsModule
  static const String department = 'Department';
  static const String departments = 'Departments';
  static const String selectDepartment = 'Select Department';
  static const String pleaseSelectDepartment = 'Please select department';
  static const String nameDepartment = 'Department Name';
  static const String requiredNameDepartment = 'Department name is required';
  static const String editDepartment = 'Edit Department';
  static const String newDepartment = 'New Department';
  static const String addDepartment = 'Add Department';
  static const String filterDepartment = 'Filter Departments';
  static const String noDepartment = 'No Department available';
  static const String noDepartments = "No departments in selected branch";
  static const String updateUserDetails = "Update user details below";
  static const String fillUserInformation = "Fill in user information";
  static const String requiredOrganizationBranch = 'Organization and Branch are required';


  ///createUser
  static const String createUser = 'Create User';
  static const String addUser = 'Add User';
  static const String editUser = 'Edit User';
  static const String basicInformation = "Basic Information";
  static const String user = 'User';
  static const String userRole = 'User Role';
  static const String userEmail = 'User Email';
  static const String userName  = 'User Name';
  static const String userInfo  = 'UserInfo';
  static const String userRegistration  = 'User Registration';
  static const String phone = 'Phone Number';
  static const String status = 'Status';
  static const String selectStatus = 'Select Status';
  static const String pleaseSelectStatus = 'Please select status';
  static const String selectUserType = 'Select User Type';
  static const String pleaseSelectUserType = 'Please select user type';

  //noUser
  static const String noUsers = 'No User available';

  ///globalModule
  static const String selectAll = 'Select All';
  static const String deleteSelected = 'Delete Selected';
  static const String cancel = 'Cancel';
  static const String create = 'Create';
  static const String update = 'Update';
  static const String save = 'Save';
  static const String startDate = 'Start Date';
  static const String endDate = 'End Date';
  static const String start = 'Start:';
  static const String end = 'End:';
  static const String error = 'Error';
  static const String applyFilter = 'Apply Filter';
  static const String clear= 'Clear';
  static const String clearFilter = 'Clear Filter';
  static const String noFilterApplied = 'No Filters Applied';
  static const String pleaseSelectFilter = 'Please select at least one filter option (Start Date, End Date, or Organization).';
  static const String description = 'Enter Description';
  static const String pleaseDescription = 'Please select description';

  ///errorMessages
  static const String enterValidEmail = 'Enter valid email';
  static const String enterValidPassword = 'Password must be at least 6 characters';
  static const String invalidEmailOrPassword = 'Invalid email or password';
  static const String  invalidEmail = '"Invalid email"';

  ///successMessage
  static const String  organizationEditSuccessfully = 'Organization edit successfully';
  static const String  organizationAddedSuccessfully = 'Organization added successfully';
  static const String  organizationDeletedSuccessfully = 'Organization deleted successfully';
  static const String  branchAddSuccessfully = 'Branch added successfully';
  static const String  branchEditSuccessfully = 'Branch edit successfully';
  static const String  branchDeletedSuccessfully = 'Branch deleted successfully';
  static const String  userEditSuccessfully = 'User edit successfully';
  static const String  userAddedSuccessfully = 'User created successfully';
  static const String  userDeletedSuccessfully = 'User deleted successfully';
  static const String  assetEditSuccessfully = 'Asset edit successfully';
  static const String  assetAddedSuccessfully = 'Asset added successfully';
  static const String  assetDeletedSuccessfully = 'Asset deleted successfully';
  static const String  departmentEditSuccessfully = 'Department updated successfully';
  static const String  departmentAddedSuccessfully = 'Department added successfully';
  static const String  departmentDeletedSuccessfully = 'Department deleted successfully';


  ///alertMessage
  static const String  deleteAllAlert = 'Delete All';
  static const String  completeAllDetails = 'Please complete all fields';
  static const String  deleteSelectedAlert = 'Delete Selected';
  static const String  deleteAlertMessage = 'Are you sure to delete all ';
  static const String  deleteSelectAlertMessage = 'Are you sure to delete this ? ';


  ///assetModule
  static const String assetInformation = 'Asset Information';
  static const String assignment = 'Assignment';
  static const String addAsset = 'Add Asset';
  static const String editAsset = 'Edit Asset';
  static const String ucAsset = 'Asset';
  static const String ucAssets = 'Assets';
  static const String ucAssignAssets = 'Assign Assets';
  static const String lcAsset = 'asset';
  static const String lcAssets = 'assets';
  static const String noAssetsFound = 'No assets found';
  static const String ucAssetName = 'Asset Name';
  static const String lcAssetName = 'asset name';
  static const String ucUniqueId = "Unique ID";
  static const String lcUniqueId = "unique id";
  static const String ucBrand = "Brand";
  static const String lcBrand = "brand";
  static const String lcModel = "model";
  static const String ucModel = "Model";
  static const String lcAssetBrand = "asset brand";
  static const String lcAssetModel = "asset model";
  static const String ucSerialNumber = "Serial Number";
  static const String lcSerialNumber = "serial number";


  static const String badRequest = 'Bad Request';
  static const String unauthorized = 'Unauthorized';
  static const String forbidden = 'Forbidden';
  static const String notFound = 'Not Found';
  static const String internalServerError = 'Internal Server Error';
  static const String badGateAway = 'Bad GateAway';
  static const String soManyBadRequest = 'So Many Bad Request';
  static const String noInternet = 'No Internet.';
  static const String unexpectedErrorOccurred = 'Unexpected Error Occurred';
  static const String defaultErrorMessage = 'Oops Something Went Wrong';
  static const String connectionTimeout = 'Connection Timeout';
  static const String cancelRequest = 'Cancel Request';

  static const String logout = 'Logout';

  static const String editAssignAsset = 'Edit Assign Asset';

  static const String assignAsset = 'Assign Asset';

  static const String pleaseSelectUser = 'Please select user';

  static const String pleaseSelectAsset = 'Please select asset';

  static const String assign = 'Assign';



}

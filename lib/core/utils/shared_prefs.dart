
import 'package:shared_preferences/shared_preferences.dart';

import 'app_logger.dart';

class SharedPreference {
  static final Future<SharedPreferences> _prefs =
  SharedPreferences.getInstance();
  static SharedPreferences? _prefsInstance;
  static const String prefUserDetail = "user_detail";
  static const String prefProfileDetails = "profile_details";
  static const String prefIsLoggedIn = "is_loggedin";
  static const String prefIsAppFirstTime = "is_app_first_time";
  static const String prefsUserId = "user_id";
  static const String prefsBrandingUserId = "branding_user_id";
  static const String prefsBrandingUserAccessToken = "branding_user_access_token";
  static const String prefsUserAccessToken = "user_access_token";
  static const String prefsUserRefreshToken = "user_refresh_token";
  static const String prefsIsFirstTimeLogin = "user_first_time_login";
  static const String prefsUpdateDeviceId = "user_device_id";
  static const String prefsUpdateDeviceToken = "user_device_token";
  static const String prefsUserName = "user_name";
  static const String prefsUserFullName = "user_full_image";
  static const String prefsUserEarningStars = "user_earning_stars";
  static const String prefsUserProfileImage = "user_profile_image";
  static const String prefIsUserVerified = "is_User_Verified";
  static const String prefIsUserEmail = "user_email";
  static const String prefIsUserRole = "user_role";
  static const String prefIsUserMobileNumber = "user_mobile_number";
  static const String prefIsUserMobileNumberOtp = "user_mobile_number_otp";
  static const String prefsVideoQualityType = "video_quality_type";
  static const String prefsUserProfile = "user_profile";
  static const String prefOrganizationId = "organization_id";

  static Future<void> init() async {
    _prefsInstance = await _prefs;
  }

  static void dispose() {
    _prefsInstance = null;
    AppLogger.log("Dispose called");
  }

  static Future<int> getInt(String key, int value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key) ?? value;
  }

  static setInt(String key, int value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(key, value);
  }

  static setString(String key, String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  static setStringList(String key, List<String> value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList(key, value);
  }

  static Future<List<String>?> getStringList(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key);
  }

  static setBool(String key, bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, value);
  }

  static Future<bool> getBool(String key, bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? value;
  }

  static setDouble(String key, double value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setDouble(key, value);
  }

  static Future<double> getDouble(String key, double value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(key) ?? value;
  }

  static Future<bool> clear() async {
    var instance = await _prefs;
    return instance.clear();
  }

  void setIsLoggedIn(bool isLoggedIn) {
    setBool(prefIsLoggedIn, isLoggedIn);
  }

  static bool isLoggedIn() {
    return _prefsInstance!.getBool(prefIsLoggedIn) ?? false;
  }

  void setUserId(String? userId) {
    setString(prefsUserId, userId ?? '0');
  }

  static String? userId() {
    return _prefsInstance!.getString(prefsUserId);
  }
  static String? brandingUserId() {
    return _prefsInstance!.getString(prefsBrandingUserId);
  }

  void setBrandingUserId(String? userId) {
    setString(prefsBrandingUserId, userId ?? "0");
  }

  void setAccessToken(String accessToken) {
    setString(prefsUserAccessToken, accessToken);
  }

  static String accessToken() {
    return _prefsInstance!.getString(prefsUserAccessToken) ?? '';
  }
  void setBrandingAccessToken(String accessToken) {
    setString(prefsBrandingUserAccessToken, accessToken);
  }

  static String brandingAccessToken() {
    return _prefsInstance!.getString(prefsBrandingUserAccessToken) ?? '';
  }

  void setRefreshToken(String refreshToken) {
    setString(prefsUserRefreshToken, refreshToken);
  }

  static String refreshToken() {
    return _prefsInstance!.getString(prefsUserRefreshToken) ?? '';
  }

  Future<void> setDeviceToken(String deviceId) async {
    setString(prefsUpdateDeviceToken, deviceId);
  }

  static String deviceToken() {
    return _prefsInstance!.getString(prefsUpdateDeviceToken) ?? '';
  }

  void setUserName(String? userId) {
    setString(prefsUserName, userId!);
  }

  static String? getUserName() {
    return _prefsInstance!.getString(prefsUserName);
  }

  void setUserProfileImage(String? userImage) {
    setString(prefsUserProfileImage, userImage!);
  }

  static String? userProfileImage() {
    return _prefsInstance!.getString(prefsUserProfileImage);
  }

  void setIsUserVerified(bool isUserVerified) {
    setBool(prefIsUserVerified, isUserVerified);
  }

  static bool isUserVerified() {
    return _prefsInstance!.getBool(prefIsUserVerified) ?? false;
  }

  void setUserEarningStars(String? userEarningStars) {
    setString(prefsUserEarningStars, userEarningStars!);
  }

  static String? userEarningStars() {
    return _prefsInstance!.getString(prefsUserEarningStars);
  }

  void setUserMobileNumber(String? userMobile) {
    setString(prefIsUserMobileNumber, userMobile!);
  }

  static String? getUserMobileNumber() {
    return _prefsInstance!.getString(prefIsUserMobileNumber);
  }

  void setUserEmail(String? userEmail) {
    setString(prefIsUserEmail, userEmail!);
  }

  static String? getUserEmail() {
    return _prefsInstance!.getString(prefIsUserEmail);
  }

   void setUserRole(String userWallet) {
    setString(prefIsUserRole, userWallet);
  }

  static String getUserRole() {
    return _prefsInstance?.getString(prefIsUserRole) ?? '';
  }

  void setUserOrganizationId(String organizationId) {
    setString(prefOrganizationId, organizationId);
  }

  static String? getUserOrganizationId(){
    return _prefsInstance!.getString(prefOrganizationId);
  }

  // static Future<void> setUserOrganizationId(String organizationId) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString(prefOrganizationId, organizationId);
  // }
  //
  // static Future<String?> getUserOrganizationId() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   return prefs.getString(prefOrganizationId);
  // }

  void signOut() {
    setIsLoggedIn(false);
    setAccessToken('');
    setBrandingAccessToken('');
    setRefreshToken('');
    setUserId('0');
    setBrandingUserId('0');
    setUserName('');
    setUserProfileImage('');
    setUserMobileNumber('');
    setUserEmail('');
  }


  void setOrganizationId(String? orgId) {
    setString(prefOrganizationId, orgId ?? '');
  }

  static String? getOrganizationId() {
    return _prefsInstance?.getString(prefOrganizationId);
  }


  static void clearAll() {
    _prefsInstance?.clear();
  }





  //Profile Page
  void setUserISDCode(String? code) {
    setString("user_isd_code", code ?? '');
  }

  static String? getUserISDCode() {
    return _prefsInstance!.getString("user_isd_code");
  }

  void setUserStatus(String? status) {
    setString("user_status", status ?? '');
  }

  static String? getUserStatus() {
    return _prefsInstance!.getString("user_status");
  }

  void setUserEmailVerified(bool value) {
    setBool("user_email_verified", value);
  }

  static bool? getUserEmailVerified() {
    return _prefsInstance?.getBool("user_email_verified");
  }

  void setUserDeleted(bool value) {
    setBool("user_deleted", value);
  }

  static bool? getUserDeleted() {
    return _prefsInstance?.getBool("user_deleted");
  }

  void setUserDeletedAt(String? dateTime) {
    setString("user_deleted_at", dateTime ?? '');
  }

  static String? getUserDeletedAt() {
    return _prefsInstance!.getString("user_deleted_at");
  }

  void setUserCreatedAt(String? dateTime) {
    setString("user_created_at", dateTime ?? '');
  }

  static String? getUserCreatedAt() {
    return _prefsInstance!.getString("user_created_at");
  }

  void setUserUpdatedAt(String? dateTime) {
    setString("user_updated_at", dateTime ?? '');
  }

  static String? getUserUpdatedAt() {
    return _prefsInstance!.getString("user_updated_at");
  }

  void setUserBranchId(String? id) {
    setString("user_branch_id", id ?? '');
  }

  static String? getUserBranchId() {
    return _prefsInstance!.getString("user_branch_id");
  }


  void setUserDepartmentId(String? id) {
    setString("user_department_id", id ?? '');
  }

  static String? getUserDepartmentId() {
    return _prefsInstance!.getString("user_department_id");
  }


  void setUserCompanyId(String? id) {
    setString("user_company_id", id ?? '');
  }

  static String? getUserCompanyId() {
    return _prefsInstance!.getString("user_company_id");
  }

  //static getBranchId() {}


}

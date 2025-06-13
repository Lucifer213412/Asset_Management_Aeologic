class StandardUserRequest {
  final String userName;
  final String email;
  final String phone;
  final String userRole;
  final String status;
  final String branchId;
  final String departmentId;
  final String companyId;

  StandardUserRequest({
    required this.userName,
    required this.email,
    required this.phone,
    required this.userRole,
    required this.status,
    required this.branchId,
    required this.departmentId,
    required this.companyId,
  });

  Map<String, dynamic> toJson() {
    return {
      "userName": userName,
      "email": email,
      "phone": phone,
      "userRole": userRole,
      "status": status,
      "branchId": branchId,
      "departmentId": departmentId,
      "companyId": companyId,
    };
  }
}

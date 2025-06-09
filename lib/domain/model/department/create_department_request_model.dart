class CreateDepartmentRequest {
  final String? departmentName;
  final String? branchId;

  CreateDepartmentRequest({
    this.departmentName,
    this.branchId,
  });

  factory CreateDepartmentRequest.fromJson(Map<String, dynamic> json) {
    return CreateDepartmentRequest(
      departmentName: json['departmentName'] as String?,
      branchId: json['branchId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'departmentName': departmentName,
      'branchId': branchId,
    };
  }
}

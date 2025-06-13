class UpdateDepartmentRequest {
  final String? departmentName;

  UpdateDepartmentRequest({this.departmentName});

  factory UpdateDepartmentRequest.fromJson(Map<String, dynamic> json) {
    return UpdateDepartmentRequest(
      departmentName: json['departmentName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'departmentName': departmentName,
    };
  }
}

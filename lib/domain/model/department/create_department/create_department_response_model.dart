class CreateDepartmentResponse {
  final int? status;
  final bool? success;
  final String? message;
  final DepartmentData? data;

  CreateDepartmentResponse({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory CreateDepartmentResponse.fromJson(Map<String, dynamic> json) {
    return CreateDepartmentResponse(
      status: json['statusCode'] as int?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? DepartmentData.fromJson(json['data']) : null,
    );
  }
}

class DepartmentData {
  final Department? department;

  DepartmentData({this.department});

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
    );
  }
}

class Department {
  final String? id;
  final String? departmentName;
  final String? branchId;
  final bool? deleted;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  Department({
    this.id,
    this.departmentName,
    this.branchId,
    this.deleted,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'] as String?,
      departmentName: json['departmentName'] as String?,
      branchId: json['branchId'] as String?,
      deleted: json['deleted'] as bool?,
      deletedAt: json['deletedAt'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );
  }
}

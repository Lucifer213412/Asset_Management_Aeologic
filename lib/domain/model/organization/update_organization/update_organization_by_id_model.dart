class UpdateOrganizationResponse {
  final int status;
  final bool success;
  final String message;
  final OrganizationData? data;

  UpdateOrganizationResponse({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  factory UpdateOrganizationResponse.fromJson(Map<String, dynamic> json) {
    return UpdateOrganizationResponse(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? OrganizationData.fromJson(json['data']) : null,
    );
  }
}

class OrganizationData {
  final OrganizationResult? result;

  OrganizationData({this.result});

  factory OrganizationData.fromJson(Map<String, dynamic> json) {
    return OrganizationData(
      result: json['result'] != null ? OrganizationResult.fromJson(json['result']) : null,
    );
  }
}

class OrganizationResult {
  final String id;
  final String organizationName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Branch>? branches;

  OrganizationResult({
    required this.id,
    required this.organizationName,
    required this.createdAt,
    required this.updatedAt,
    this.branches,
  });

  factory OrganizationResult.fromJson(Map<String, dynamic> json) {
    return OrganizationResult(
      id: json['id'],
      organizationName: json['organizationName'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => Branch.fromJson(e))
          .toList(),
    );
  }
}

class Branch {
  final String id;
  final String branchName;
  final String branchLocation;
  final List<Department>? departments;
  final List<User>? users;
  final List<Asset>? assets;

  Branch({
    required this.id,
    required this.branchName,
    required this.branchLocation,
    this.departments,
    this.users,
    this.assets,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      branchLocation: json['branchLocation'],
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => Department.fromJson(e))
          .toList(),
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e))
          .toList(),
      assets: (json['assets'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList(),
    );
  }
}

class Department {
  final String id;
  final String departmentName;

  Department({
    required this.id,
    required this.departmentName,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      departmentName: json['departmentName'],
    );
  }
}

class User {
  final String id;
  final String userName;
  final String email;

  User({
    required this.id,
    required this.userName,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      userName: json['userName'],
      email: json['email'],
    );
  }
}

class Asset {
  final String id;
  final String assetName;
  final String status;

  Asset({
    required this.id,
    required this.assetName,
    required this.status,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      status: json['status'],
    );
  }
}

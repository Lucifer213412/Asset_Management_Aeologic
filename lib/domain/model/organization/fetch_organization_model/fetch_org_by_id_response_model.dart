class FetchOrganizationById {
  final int statusCode;
  final String message;
  final OrganizationData data;

  FetchOrganizationById({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory FetchOrganizationById.fromJson(Map<String, dynamic> json) {
    return FetchOrganizationById(
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: OrganizationData.fromJson(json['data'] ?? {}),
    );
  }
}

class OrganizationData {
  final OrganizationResult result;

  OrganizationData({
    required this.result,
  });

  factory OrganizationData.fromJson(Map<String, dynamic> json) {
    return OrganizationData(
      result: OrganizationResult.fromJson(json['result'] ?? {}),
    );
  }
}

class OrganizationResult {
  final String id;
  final String organizationName;
  final String? createdAt;
  final String? updatedAt;
  final List<Branch> branches;

  OrganizationResult({
    required this.id,
    required this.organizationName,
    this.createdAt,
    this.updatedAt,
    required this.branches,
  });

  factory OrganizationResult.fromJson(Map<String, dynamic> json) {
    return OrganizationResult(
      id: json['id'] ?? '',
      organizationName: json['organizationName'] ?? '',
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => Branch.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class Branch {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;
  final List<Department> departments;
  final List<User> users;
  final List<Asset> assets;

  Branch({
    this.id,
    this.branchName,
    this.state,
    this.city,
    this.departments = const [],
    this.users = const [],
    this.assets = const [],
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => Department.fromJson(e))
          .toList() ??
          [],
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e))
          .toList() ??
          [],
      assets: (json['assets'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class Department {
  final String? id;
  final String? departmentName;

  Department({this.id, this.departmentName});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      departmentName: json['departmentName'],
    );
  }
}

class User {
  final String? id;
  final String? userName;
  final String? email;

  User({this.id, this.userName, this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      userName: json['userName'],
      email: json['email'],
    );
  }
}

class Asset {
  final String? id;
  final String? assetName;
  final String? status;

  Asset({this.id, this.assetName, this.status});

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      status: json['status'],
    );
  }
}

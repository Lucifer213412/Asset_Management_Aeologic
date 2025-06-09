class OrganizationByIdModel {
  final int? status;
  final bool? success;
  final String? message;
  final OrganizationData? data;

  OrganizationByIdModel({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory OrganizationByIdModel.fromJson(Map<String, dynamic> json) {
    return OrganizationByIdModel(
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
  final String? id;
  final String? organizationName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<Branch>? branches;

  OrganizationResult({
    this.id,
    this.organizationName,
    this.createdAt,
    this.updatedAt,
    this.branches,
  });

  factory OrganizationResult.fromJson(Map<String, dynamic> json) {
    return OrganizationResult(
      id: json['id'],
      organizationName: json['organizationName'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      branches: json['branches'] != null
          ? List<Branch>.from(json['branches'].map((x) => Branch.fromJson(x)))
          : [],
    );
  }
}

class Branch {
  final String? id;
  final String? branchName;
  final String? branchLocation;
  final List<Department>? departments;
  final List<User>? users;
  final List<Asset>? assets;

  Branch({
    this.id,
    this.branchName,
    this.branchLocation,
    this.departments,
    this.users,
    this.assets,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      branchLocation: json['branchLocation'],
      departments: json['departments'] != null
          ? List<Department>.from(json['departments'].map((x) => Department.fromJson(x)))
          : [],
      users: json['users'] != null
          ? List<User>.from(json['users'].map((x) => User.fromJson(x)))
          : [],
      assets: json['assets'] != null
          ? List<Asset>.from(json['assets'].map((x) => Asset.fromJson(x)))
          : [],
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

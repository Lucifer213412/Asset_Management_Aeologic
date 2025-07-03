class UpdateBranchResponse {
  final int status;
  final bool success;
  final String message;
  final BranchData? data;

  UpdateBranchResponse({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  factory UpdateBranchResponse.fromJson(Map<String, dynamic> json) {
    return UpdateBranchResponse(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? BranchData.fromJson(json['data']) : null,
    );
  }
}

class BranchData {
  final Branch? branch;

  BranchData({this.branch});

  factory BranchData.fromJson(Map<String, dynamic> json) {
    return BranchData(
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
    );
  }
}

class Branch {
  final String id;
  final String branchName;
  final String state;
  final String city;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Company? company;
  final List<Department>? departments;
  final List<User>? users;
  final List<Asset>? assets;

  Branch({
    required this.id,
    required this.branchName,
    required this.state,
    required this.city,
    required this.createdAt,
    required this.updatedAt,
    this.company,
    this.departments,
    this.users,
    this.assets,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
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

class Company {
  final String id;
  final String organizationName;

  Company({
    required this.id,
    required this.organizationName,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      organizationName: json['organizationName'],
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
  final String? userName;
  final String? email;

  User({
    required this.id,
    this.userName,
    this.email,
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

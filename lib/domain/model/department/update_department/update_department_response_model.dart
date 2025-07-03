class UpdateDepartmentResponse {
  final int status;
  final bool success;
  final String message;
  final DepartmentData? data;

  UpdateDepartmentResponse({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  factory UpdateDepartmentResponse.fromJson(Map<String, dynamic> json) {
    return UpdateDepartmentResponse(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? DepartmentData.fromJson(json['data']) : null,
    );
  }
}

class DepartmentData {
  final Department? department;

  DepartmentData({this.department});

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      department: json['department'] != null ? Department.fromJson(json['department']) : null,
    );
  }
}

class Department {
  final String id;
  final String departmentName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Branch? branch;
  final List<User>? users;
  final List<Asset>? asset;

  Department({
    required this.id,
    required this.departmentName,
    required this.createdAt,
    required this.updatedAt,
    this.branch,
    this.users,
    this.asset,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      departmentName: json['departmentName'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e))
          .toList(),
      asset: (json['Asset'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList(),
    );
  }
}

class Branch {
  final String id;
  final String branchName;
  final String state;
  final String city;
  final String companyId;

  Branch({
    required this.id,
    required this.branchName,
    required this.state,
    required this.city,
    required this.companyId,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      companyId: json['companyId'],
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

class Department {
  final int id;
  final String name;
  final int branchId;

  Department({required this.id, required this.name, required this.branchId});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      name: json['name'],
      branchId: json['branchId'],
    );
  }
}
class DepartmentResponse {
  final bool? success;
  final String? message;
  final List<DepartmentData> data;

  DepartmentResponse({
     this.success,
     this.message,
    required this.data,
  });

  factory DepartmentResponse.fromJson(Map<String, dynamic> json) {
    return DepartmentResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => DepartmentData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.map((e) => e.toJson()).toList(),
  };
}

class DepartmentData {
  final String id;
  final String departmentName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Branch branch;
  final List<SimpleUser> users;
  final List<dynamic> asset;

  DepartmentData({
    required this.id,
    required this.departmentName,
    required this.createdAt,
    required this.updatedAt,
    required this.branch,
    required this.users,
    required this.asset,
  });

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      id: json['id'] as String,
      departmentName: json['departmentName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      branch: Branch.fromJson(json['branch'] as Map<String, dynamic>),
      users: (json['users'] as List<dynamic>)
          .map((e) => SimpleUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      asset: json['Asset'] as List<dynamic>,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'departmentName': departmentName,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'branch': branch.toJson(),
    'users': users.map((e) => e.toJson()).toList(),
    'Asset': asset,
  };
}

class Branch {
  final String id;
  final String branchName;
  final String branchLocation;

  Branch({
    required this.id,
    required this.branchName,
    required this.branchLocation,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] as String,
      branchName: json['branchName'] as String,
      branchLocation: json['branchLocation'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'branchName': branchName,
    'branchLocation': branchLocation,
  };
}

class SimpleUser {
  final String id;
  final String userName;
  final String email;

  SimpleUser({
    required this.id,
    required this.userName,
    required this.email,
  });

  factory SimpleUser.fromJson(Map<String, dynamic> json) {
    return SimpleUser(
      id: json['id'] as String,
      userName: json['userName'] as String,
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userName': userName,
    'email': email,
  };
}

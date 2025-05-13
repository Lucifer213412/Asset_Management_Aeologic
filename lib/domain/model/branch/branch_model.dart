class DummyBranch {
  final int id;
  final String name;
  final String location;
  final int organizationId;
  final DateTime createdAt;
  final DateTime updatedAt;

  DummyBranch({
    required this.id,
    required this.name,
    required this.location,
    required this.organizationId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DummyBranch.fromJson(Map<String, dynamic> json) {
    return DummyBranch(
      id: json['id'],
      name: json['name'],
      location: json['location'],
      organizationId: json['organizationId'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
class BranchResponse {
  final bool? success;
  final String? message;
  final List<Branch> data;

  BranchResponse({
     this.success,
     this.message,
    required this.data,
  });

  factory BranchResponse.fromJson(Map<String, dynamic> json) {
    return BranchResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => Branch.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.map((e) => e.toJson()).toList(),
  };
}

class Branch {
  final String id;
  final String branchName;
  final String branchLocation;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Company company;
  final List<Department> departments;
  final List<SimpleUser> users;
  final List<dynamic> assets;

  Branch({
    required this.id,
    required this.branchName,
    required this.branchLocation,
    required this.createdAt,
    required this.updatedAt,
    required this.company,
    required this.departments,
    required this.users,
    required this.assets,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] as String,
      branchName: json['branchName'] as String,
      branchLocation: json['branchLocation'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      company: Company.fromJson(json['company'] as Map<String, dynamic>),
      departments: (json['departments'] as List<dynamic>)
          .map((e) => Department.fromJson(e as Map<String, dynamic>))
          .toList(),
      users: (json['users'] as List<dynamic>)
          .map((e) => SimpleUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      assets: json['assets'] as List<dynamic>,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'branchName': branchName,
    'branchLocation': branchLocation,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'company': company.toJson(),
    'departments': departments.map((e) => e.toJson()).toList(),
    'users': users.map((e) => e.toJson()).toList(),
    'assets': assets,
  };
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
      id: json['id'] as String,
      organizationName: json['organizationName'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'organizationName': organizationName,
  };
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
      id: json['id'] as String,
      departmentName: json['departmentName'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'departmentName': departmentName,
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

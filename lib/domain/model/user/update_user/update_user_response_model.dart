class UpdateUserResponse {
  final int statusCode;
  final String message;
  final UserData? data;

  UpdateUserResponse({
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory UpdateUserResponse.fromJson(Map<String, dynamic> json) {
    return UpdateUserResponse(
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }
}

class UserData {
  final User? user;

  UserData({this.user});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class User {
  final String id;
  final String email;
  final String userName;
  final String phone;
  final String? image;
  final String status;
  final String userRole;
  final bool isEmailVerified;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Company? company;
  final Branch? branch;
  final Department? department;

  User({
    required this.id,
    required this.email,
    required this.userName,
    required this.phone,
    this.image,
    required this.status,
    required this.userRole,
    required this.isEmailVerified,
    required this.createdAt,
    required this.updatedAt,
    this.company,
    this.branch,
    this.department,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      userName: json['userName'],
      phone: json['phone'],
      image: json['image'],
      status: json['status'],
      userRole: json['userRole'],
      isEmailVerified: json['isEmailVerified'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      department: json['department'] != null ? Department.fromJson(json['department']) : null,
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

class Branch {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;

  Branch({this.id, this.branchName, this.state, this.city});

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] as String?,
      branchName: json['branchName'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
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

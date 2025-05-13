class UserListModel {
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
  final UserBranch? branch;
  final UserDepartment? department;

  UserListModel({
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

  factory UserListModel.fromJson(Map<String, dynamic> json) {
    return UserListModel(
      id: json['id'] as String,
      email: json['email'] as String,
      userName: json['userName'] as String,
      phone: json['phone'] as String,
      image: json['image'] as String?,
      status: json['status'] as String,
      userRole: json['userRole'] as String,
      isEmailVerified: json['isEmailVerified'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      company: json['company'] != null
          ? Company.fromJson(json['company'] as Map<String, dynamic>)
          : null,
      branch: json['branch'] != null
          ? UserBranch.fromJson(json['branch'] as Map<String, dynamic>)
          : null,
      department: json['department'] != null
          ? UserDepartment.fromJson(json['department'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'userName': userName,
    'phone': phone,
    'image': image,
    'status': status,
    'userRole': userRole,
    'isEmailVerified': isEmailVerified,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'company': company?.toJson(),
    'branch': branch?.toJson(),
    'department': department?.toJson(),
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

class UserBranch {
  final String id;
  final String branchName;

  UserBranch({
    required this.id,
    required this.branchName,
  });

  factory UserBranch.fromJson(Map<String, dynamic> json) {
    return UserBranch(
      id: json['id'] as String,
      branchName: json['branchName'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'branchName': branchName,
  };
}

class UserDepartment {
  final String id;
  final String departmentName;

  UserDepartment({
    required this.id,
    required this.departmentName,
  });

  factory UserDepartment.fromJson(Map<String, dynamic> json) {
    return UserDepartment(
      id: json['id'] as String,
      departmentName: json['departmentName'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'departmentName': departmentName,
  };
}

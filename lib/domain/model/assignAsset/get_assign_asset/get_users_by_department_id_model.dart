class UsersResponse {
  final int? status;
  final bool? success;
  final String? message;
  final UsersData? data;

  UsersResponse({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory UsersResponse.fromJson(Map<String, dynamic> json) {
    return UsersResponse(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? UsersData.fromJson(json['data']) : null,
    );
  }
}

class UsersData {
  final List<User>? users;
  final Pagination? pagination;

  UsersData({this.users, this.pagination});

  factory UsersData.fromJson(Map<String, dynamic> json) {
    return UsersData(
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
    );
  }
}

class User {
  final String? id;
  final String? email;
  final String? userName;
  final String? phone;
  final String? image;
  final String? status;
  final String? userRole;
  final bool? isEmailVerified;
  final String? createdAt;
  final String? updatedAt;
  final Company? company;
  final Branch? branch;
  final Department? department;

  User({
    this.id,
    this.email,
    this.userName,
    this.phone,
    this.image,
    this.status,
    this.userRole,
    this.isEmailVerified,
    this.createdAt,
    this.updatedAt,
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
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      department: json['department'] != null ? Department.fromJson(json['department']) : null,
    );
  }
}

class Company {
  final String? id;
  final String? organizationName;

  Company({this.id, this.organizationName});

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

  Branch({this.id, this.branchName});

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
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

class Pagination {
  final int? total;
  final int? page;
  final int? limit;
  final int? totalPages;

  Pagination({
    this.total,
    this.page,
    this.limit,
    this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}

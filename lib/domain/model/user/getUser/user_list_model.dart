class UserListResponse {
  final int? status;
  final bool? success;
  final String? message;
  final UserListData? data;

  UserListResponse({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory UserListResponse.fromJson(Map<String, dynamic> json) {
    return UserListResponse(
      status: json['statusCode'] as int?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? UserListData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class UserListData {
  final List<UserListModel>? users;
  final UserPagination? pagination;

  UserListData({
    this.users,
    this.pagination,
  });

  factory UserListData.fromJson(Map<String, dynamic> json) {
    return UserListData(
      users: (json['users'] as List<dynamic>?)
          ?.map((x) => UserListModel.fromJson(x as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? UserPagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}

class UserPagination {
  final int? totalData;
  final int? page;
  final int? limit;
  final int? totalPages;
  final String? mode;

  UserPagination({
    this.totalData,
    this.page,
    this.limit,
    this.totalPages,
    this.mode,
  });

  factory UserPagination.fromJson(Map<String, dynamic> json) {
    return UserPagination(
      totalData: json['totalData'] as int?,
      page: json['page'] as int?,
      limit: json['limit'] as int?,
      totalPages: json['totalPages'] as int?,
      mode: json['mode'] as String?,
    );
  }
}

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
}

class UserBranch {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;

  UserBranch({this.id, this.branchName, this.state, this.city});

  factory UserBranch.fromJson(Map<String, dynamic> json) {
    return UserBranch(
      id: json['id'] as String?,
      branchName: json['branchName'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
    );
  }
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
}


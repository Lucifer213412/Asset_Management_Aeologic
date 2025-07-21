// class DepartmentResponseByBranchID {
//   final bool? success;
//   final String? message;
//   final List<DepartmentsByBranch>? data;
//   final int? totalData;
//   final int? page;
//   final int? limit;
//   final int? totalPages;
//
//   DepartmentResponseByBranchID({
//     this.success,
//     this.message,
//     this.data,
//     this.totalData,
//     this.page,
//     this.limit,
//     this.totalPages,
//   });
//
//   factory DepartmentResponseByBranchID.fromJson(Map<String, dynamic> json) {
//     return DepartmentResponseByBranchID(
//       success: json['success'],
//       message: json['message'],
//       data: (json['data'] as List?)?.map((x) => DepartmentsByBranch.fromJson(x)).toList(),
//       totalData: json['totalData'],
//       page: json['page'],
//       limit: json['limit'],
//       totalPages: json['totalPages'],
//     );
//   }
// }
//
// class DepartmentsByBranch {
//   final String? id;
//   final String? departmentName;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final Branch? branch;
//   final List<User>? users;
//   final List<dynamic>? asset;
//
//   DepartmentsByBranch({
//     this.id,
//     this.departmentName,
//     this.createdAt,
//     this.updatedAt,
//     this.branch,
//     this.users,
//     this.asset,
//   });
//
//   factory DepartmentsByBranch.fromJson(Map<String, dynamic> json) {
//     return DepartmentsByBranch(
//       id: json['id'],
//       departmentName: json['departmentName'],
//       createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
//       updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
//       branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
//       users: (json['users'] as List?)?.map((x) => User.fromJson(x)).toList(),
//       asset: json['Asset'] as List?,
//     );
//   }
// }
//
// class Branch {
//   final String? id;
//   final String? branchName;
//   final String? branchLocation;
//
//   Branch({
//     this.id,
//     this.branchName,
//     this.branchLocation,
//   });
//
//   factory Branch.fromJson(Map<String, dynamic> json) {
//     return Branch(
//       id: json['id'],
//       branchName: json['branchName'],
//       branchLocation: json['branchLocation'],
//     );
//   }
// }
//
// class User {
//   final String? id;
//   final String? userName;
//   final String? email;
//
//   User({
//     this.id,
//     this.userName,
//     this.email,
//   });
//
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       userName: json['userName'],
//       email: json['email'],
//     );
//   }
// }
class DepartmentResponseByBranchID {
  final bool? success;
  final String? message;
  final DepartmentDataWrapper? data;

  DepartmentResponseByBranchID({
    this.success,
    this.message,
    this.data,
  });

  factory DepartmentResponseByBranchID.fromJson(Map<String, dynamic> json) {
    return DepartmentResponseByBranchID(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? DepartmentDataWrapper.fromJson(json['data']) : null,
    );
  }
}

class DepartmentDataWrapper {
  final List<DepartmentsByBranch>? departments;
  final Pagination? pagination;

  DepartmentDataWrapper({
    this.departments,
    this.pagination,
  });

  factory DepartmentDataWrapper.fromJson(Map<String, dynamic> json) {
    return DepartmentDataWrapper(
      departments: (json['departments'] as List?)
          ?.map((x) => DepartmentsByBranch.fromJson(x))
          .toList(),
      pagination: json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null,
    );
  }
}

class DepartmentsByBranch {
  final String? id;
  final String? departmentName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Branch? branch;
  final List<User>? users;
  final List<dynamic>? asset;

  DepartmentsByBranch({
    this.id,
    this.departmentName,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.users,
    this.asset,
  });

  factory DepartmentsByBranch.fromJson(Map<String, dynamic> json) {
    return DepartmentsByBranch(
      id: json['id'],
      departmentName: json['departmentName'],
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      users: (json['users'] as List?)?.map((x) => User.fromJson(x)).toList(),
      asset: json['Asset'] as List? ?? [],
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

class User {
  final String? id;
  final String? userName;
  final String? email;

  User({
    this.id,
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

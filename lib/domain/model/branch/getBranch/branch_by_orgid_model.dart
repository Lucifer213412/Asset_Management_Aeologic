// class BranchResponseByOrgId {
//   final bool? success;
//   final String? message;
//   final List<BranchByOrg>? data;
//   final int? totalData;
//   final int? page;
//   final int? limit;
//   final int? totalPages;
//
//   BranchResponseByOrgId({
//     this.success,
//     this.message,
//     this.data,
//     this.totalData,
//     this.page,
//     this.limit,
//     this.totalPages,
//   });
//
//   factory BranchResponseByOrgId.fromJson(Map<String, dynamic> json) {
//     return BranchResponseByOrgId(
//       success: json['success'],
//       message: json['message'],
//       data: (json['data'] as List?)?.map((e) => BranchByOrg.fromJson(e)).toList(),
//       totalData: json['totalData'],
//       page: json['page'],
//       limit: json['limit'],
//       totalPages: json['totalPages'],
//     );
//   }
// }
//
// class BranchByOrg {
//   final String? id;
//   final String? branchName;
//   final String? branchLocation;
//   final String? createdAt;
//   final List<Department>? departments;
//   final List<User>? users;
//   final List<dynamic>? assets;
//
//   BranchByOrg({
//     this.id,
//     this.branchName,
//     this.branchLocation,
//     this.createdAt,
//     this.departments,
//     this.users,
//     this.assets,
//   });
//
//   factory BranchByOrg.fromJson(Map<String, dynamic> json) {
//     return BranchByOrg(
//       id: json['id'],
//       branchName: json['branchName'],
//       branchLocation: json['branchLocation'],
//       createdAt: json['createdAt'],
//       departments: (json['departments'] as List?)
//           ?.map((e) => Department.fromJson(e))
//           .toList(),
//       users: (json['users'] as List?)?.map((e) => User.fromJson(e)).toList(),
//       assets: json['assets'] ?? [],
//     );
//   }
// }
//
// class Department {
//   final String? id;
//   final String? departmentName;
//
//   Department({
//     this.id,
//     this.departmentName,
//   });
//
//   factory Department.fromJson(Map<String, dynamic> json) {
//     return Department(
//       id: json['id'],
//       departmentName: json['departmentName'],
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
class BranchResponseByOrgId {
  final int? status;
  final bool? success;
  final String? message;
  final BranchDataWrapper? data;

  BranchResponseByOrgId({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory BranchResponseByOrgId.fromJson(Map<String, dynamic> json) {
    return BranchResponseByOrgId(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? BranchDataWrapper.fromJson(json['data']) : null,
    );
  }
}

class BranchDataWrapper {
  final List<BranchByOrg>? branches;
  final PaginationBranch? pagination;

  BranchDataWrapper({
    this.branches,
    this.pagination,
  });

  factory BranchDataWrapper.fromJson(Map<String, dynamic> json) {
    return BranchDataWrapper(
      branches: (json['branches'] as List?)?.map((e) => BranchByOrg.fromJson(e)).toList(),
      pagination: json['pagination'] != null ? PaginationBranch.fromJson(json['pagination']) : null,
    );
  }
}

class BranchByOrg {
  final String? id;
  final String? branchName;
  final String? branchLocation;
  final String? createdAt;
  final List<Department>? departments;
  final List<User>? users;
  final List<Asset>? assets;

  BranchByOrg({
    this.id,
    this.branchName,
    this.branchLocation,
    this.createdAt,
    this.departments,
    this.users,
    this.assets,
  });

  factory BranchByOrg.fromJson(Map<String, dynamic> json) {
    return BranchByOrg(
      id: json['id'],
      branchName: json['branchName'],
      branchLocation: json['branchLocation'],
      createdAt: json['createdAt'],
      departments: (json['departments'] as List?)?.map((e) => Department.fromJson(e)).toList(),
      users: (json['users'] as List?)?.map((e) => User.fromJson(e)).toList(),
      assets: (json['assets'] as List?)?.map((e) => Asset.fromJson(e)).toList(),
    );
  }
}

class Department {
  final String? id;
  final String? departmentName;

  Department({
    this.id,
    this.departmentName,
  });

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

class Asset {
  final String? id;
  final String? assetName;
  final String? status;

  Asset({
    this.id,
    this.assetName,
    this.status,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      status: json['status'],
    );
  }
}

class PaginationBranch {
  final int? total;
  final int? page;
  final int? limit;
  final int? totalPages;

  PaginationBranch({
    this.total,
    this.page,
    this.limit,
    this.totalPages,
  });

  factory PaginationBranch.fromJson(Map<String, dynamic> json) {
    return PaginationBranch(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}

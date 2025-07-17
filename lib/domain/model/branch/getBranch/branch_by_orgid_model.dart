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
      pagination: json['pagination'] != null
          ? PaginationBranch.fromJson(json['pagination'])
          : null,
    );
  }
}

class BranchByOrg {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Company? company;
  final List<Department>? departments;
  final List<User>? users;
  final List<Asset>? assets;

  BranchByOrg({
    this.id,
    this.branchName,
    this.state,
    this.city,
    this.createdAt,
    this.updatedAt,
    this.company,
    this.departments,
    this.users,
    this.assets,
  });

  factory BranchByOrg.fromJson(Map<String, dynamic> json) {
    return BranchByOrg(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      departments: (json['departments'] as List?)?.map((e) => Department.fromJson(e)).toList(),
      users: (json['users'] as List?)?.map((e) => User.fromJson(e)).toList(),
      assets: (json['assets'] as List?)?.map((e) => Asset.fromJson(e)).toList(),
    );
  }
}

class Company {
  final String? id;
  final String? organizationName;

  Company({
    this.id,
    this.organizationName,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      organizationName: json['organizationName'],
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

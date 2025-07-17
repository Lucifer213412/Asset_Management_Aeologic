class AssetAssignmentsResponse {
  final int? status;
  final bool? success;
  final String? message;
  final AssignmentListData? data;

  AssetAssignmentsResponse({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory AssetAssignmentsResponse.fromJson(Map<String, dynamic> json) {
    return AssetAssignmentsResponse(
      status: json['status'] as int?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? AssignmentListData.fromJson(json['data'])
          : null,
    );
  }
}

class AssignmentListData {
  final List<Assignment>? assignments;
  final Pagination? pagination;

  AssignmentListData({this.assignments, this.pagination});

  factory AssignmentListData.fromJson(Map<String, dynamic> json) {
    return AssignmentListData(
      assignments: (json['assignments'] as List<dynamic>?)
          ?.map((e) => Assignment.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
    );
  }
}

class Assignment {
  final String? id;
  final String? assetId;
  final String? userId;
  final bool? deleted;
  final String? deletedAt;
  final String? assignedAt;
  final String? status;
  final Asset? asset;
  final User? user;

  Assignment({
    this.id,
    this.assetId,
    this.userId,
    this.deleted,
    this.deletedAt,
    this.assignedAt,
    this.status,
    this.asset,
    this.user,
  });

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'] as String?,
      assetId: json['assetId'] as String?,
      userId: json['userId'] as String?,
      deleted: json['deleted'] as bool?,
      deletedAt: json['deletedAt'] as String?,
      assignedAt: json['assignedAt'] as String?,
      status: json['status'] as String?,
      asset: json['asset'] != null ? Asset.fromJson(json['asset']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class Asset {
  final String? id;
  final String? assetName;
  final String? description;
  final String? uniqueId;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final String? purchaseDate;
  final String? cost;
  final String? warrantyEndDate;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final AssignedUser? assignedUser;
  final Company? company;
  final Branch? branch;
  final Department? department;

  Asset({
    this.id,
    this.assetName,
    this.description,
    this.uniqueId,
    this.brand,
    this.model,
    this.serialNumber,
    this.purchaseDate,
    this.cost,
    this.warrantyEndDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.assignedUser,
    this.company,
    this.branch,
    this.department,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'] as String?,
      assetName: json['assetName'] as String?,
      description: json['description'] as String?,
      uniqueId: json['uniqueId'] as String?,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      serialNumber: json['serialNumber'] as String?,
      purchaseDate: json['purchaseDate'] as String?,
      cost: json['cost'] as String?,
      warrantyEndDate: json['warrantyEndDate'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      assignedUser: json['assignedUser'] != null
          ? AssignedUser.fromJson(json['assignedUser'])
          : null,
      company:
      json['company'] != null ? Company.fromJson(json['company']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
    );
  }
}

class AssignedUser {
  final String? id;
  final String? userName;

  AssignedUser({this.id, this.userName});

  factory AssignedUser.fromJson(Map<String, dynamic> json) {
    return AssignedUser(
      id: json['id'] as String?,
      userName: json['userName'] as String?,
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
      id: json['id'] as String?,
      email: json['email'] as String?,
      userName: json['userName'] as String?,
      phone: json['phone'] as String?,
      image: json['image'] as String?,
      status: json['status'] as String?,
      userRole: json['userRole'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      company:
      json['company'] != null ? Company.fromJson(json['company']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
    );
  }
}

class Company {
  final String? id;
  final String? organizationName;

  Company({this.id, this.organizationName});

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'] as String?,
      organizationName: json['organizationName'] as String?,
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
  final String? id;
  final String? departmentName;

  Department({this.id, this.departmentName});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'] as String?,
      departmentName: json['departmentName'] as String?,
    );
  }
}

class Pagination {
  final int? total;
  final int? page;
  final int? limit;
  final int? totalPages;
  final String? mode;

  Pagination({
    this.total,
    this.page,
    this.limit,
    this.totalPages,
    this.mode,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      total: json['total'] as int?,
      page: json['page'] as int?,
      limit: json['limit'] as int?,
      totalPages: json['totalPages'] as int?,
      mode: json['mode'] as String?,
    );
  }
}

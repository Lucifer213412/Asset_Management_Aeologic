class AssignAssetResponse {
  final int? status;
  final bool? success;
  final String? message;
  final AssignAssetData? data;

  AssignAssetResponse({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory AssignAssetResponse.fromJson(Map<String, dynamic> json) {
    return AssignAssetResponse(
      status: json['status'] as int?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? AssignAssetData.fromJson(json['data']) : null,
    );
  }
}

class AssignAssetData {
  final AssignmentWrapper? assignment;

  AssignAssetData({this.assignment});

  factory AssignAssetData.fromJson(Map<String, dynamic> json) {
    return AssignAssetData(
      assignment: json['assignment'] != null
          ? AssignmentWrapper.fromJson(json['assignment'])
          : null,
    );
  }
}

class AssignmentWrapper {
  final AssignmentDetail? assignment;
  final Asset? asset;
  final User? user;

  AssignmentWrapper({this.assignment, this.asset, this.user});

  factory AssignmentWrapper.fromJson(Map<String, dynamic> json) {
    return AssignmentWrapper(
      assignment: json['assignment'] != null
          ? AssignmentDetail.fromJson(json['assignment'])
          : null,
      asset: json['asset'] != null ? Asset.fromJson(json['asset']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class AssignmentDetail {
  final String? id;
  final String? assetId;
  final String? userId;
  final bool? deleted;
  final String? deletedAt;
  final String? assignedAt;
  final String? status;
  final Asset? asset;
  final User? user;

  AssignmentDetail({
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

  factory AssignmentDetail.fromJson(Map<String, dynamic> json) {
    return AssignmentDetail(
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
  final String? status;
  final String? assignedToUserId;
  final String? branchId;
  final String? departmentId;
  final String? companyId;
  final bool? deleted;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String? purchaseDate;
  final String? cost;
  final String? warrantyEndDate;

  Asset({
    this.id,
    this.assetName,
    this.description,
    this.uniqueId,
    this.brand,
    this.model,
    this.serialNumber,
    this.status,
    this.assignedToUserId,
    this.branchId,
    this.departmentId,
    this.companyId,
    this.deleted,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.purchaseDate,
    this.cost,
    this.warrantyEndDate,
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
      status: json['status'] as String?,
      assignedToUserId: json['assignedToUserId'] as String?,
      branchId: json['branchId'] as String?,
      departmentId: json['departmentId'] as String?,
      companyId: json['companyId'] as String?,
      deleted: json['deleted'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      deletedAt: json['deletedAt'] as String?,
      purchaseDate: json['purchaseDate'] as String?,
      cost: json['cost'] as String?,
      warrantyEndDate: json['warrantyEndDate'] as String?,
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

  Branch({
    this.id,
    this.branchName,
    this.state,
    this.city,
  });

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

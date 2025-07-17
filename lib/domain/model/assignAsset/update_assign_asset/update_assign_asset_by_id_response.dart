class UpdateAssignAssetResponse {
  final int status;
  final bool success;
  final String message;
  final AssignAssetData? data;

  UpdateAssignAssetResponse({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  factory UpdateAssignAssetResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAssignAssetResponse(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? AssignAssetData.fromJson(json['data']) : null,
    );
  }
}

class AssignAssetData {
  final AssignmentContainer? assignment;

  AssignAssetData({this.assignment});

  factory AssignAssetData.fromJson(Map<String, dynamic> json) {
    return AssignAssetData(
      assignment: json['assignment'] != null
          ? AssignmentContainer.fromJson(json['assignment'])
          : null,
    );
  }
}

class AssignmentContainer {
  final Assignment? assignment;
  final Asset? asset;
  final User? user;

  AssignmentContainer({this.assignment, this.asset, this.user});

  factory AssignmentContainer.fromJson(Map<String, dynamic> json) {
    return AssignmentContainer(
      assignment: json['assignment'] != null ? Assignment.fromJson(json['assignment']) : null,
      asset: json['asset'] != null ? Asset.fromJson(json['asset']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class Assignment {
  final String id;
  final String assetId;
  final String userId;
  final bool deleted;
  final String? deletedAt;
  final String assignedAt;
  final String status;
  final Asset? asset;
  final User? user;

  Assignment({
    required this.id,
    required this.assetId,
    required this.userId,
    required this.deleted,
    this.deletedAt,
    required this.assignedAt,
    required this.status,
    this.asset,
    this.user,
  });

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'],
      assetId: json['assetId'],
      userId: json['userId'],
      deleted: json['deleted'],
      deletedAt: json['deletedAt'],
      assignedAt: json['assignedAt'],
      status: json['status'],
      asset: json['asset'] != null ? Asset.fromJson(json['asset']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class Asset {
  final String id;
  final String assetName;
  final String description;
  final String uniqueId;
  final String brand;
  final String model;
  final String serialNumber;
  final String status;
  final DateTime? purchaseDate;
  final double? cost;
  final DateTime? warrantyEndDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Company? company;
  final Branch? branch;
  final Department? department;
  final String? assignedToUserId;
  final String? branchId;
  final String? departmentId;
  final bool? deleted;
  final String? deletedAt;

  Asset({
    required this.id,
    required this.assetName,
    required this.description,
    required this.uniqueId,
    required this.brand,
    required this.model,
    required this.serialNumber,
    required this.status,
    this.purchaseDate,
    this.cost,
    this.warrantyEndDate,
    required this.createdAt,
    required this.updatedAt,
    this.company,
    this.branch,
    this.department,
    this.assignedToUserId,
    this.branchId,
    this.departmentId,
    this.deleted,
    this.deletedAt,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      description: json['description'],
      uniqueId: json['uniqueId'],
      brand: json['brand'],
      model: json['model'],
      serialNumber: json['serialNumber'],
      status: json['status'],
      purchaseDate: json['purchaseDate'] != null ? DateTime.tryParse(json['purchaseDate']) : null,
      cost: json['cost'] != null ? double.tryParse(json['cost'].toString()) : null,
      warrantyEndDate: json['warrantyEndDate'] != null ? DateTime.tryParse(json['warrantyEndDate']) : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      department: json['department'] != null ? Department.fromJson(json['department']) : null,
      assignedToUserId: json['assignedToUserId'],
      branchId: json['branchId'],
      departmentId: json['departmentId'],
      deleted: json['deleted'],
      deletedAt: json['deletedAt'],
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
  final String id;
  final String branchName;
  final String? state;
  final String? city;

  Branch({
    required this.id,
    required this.branchName,
    this.state,
    this.city,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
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

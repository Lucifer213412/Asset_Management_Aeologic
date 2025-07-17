class AssetsResponse {
  final int status;
  final bool success;
  final String message;
  final AssetsData? data;

  AssetsResponse({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  factory AssetsResponse.fromJson(Map<String, dynamic> json) {
    return AssetsResponse(
      status: json['status'] ?? 0,
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? AssetsData.fromJson(json['data']) : null,
    );
  }
}

class AssetsData {
  final List<Asset>? assets;
  final Pagination? pagination;

  AssetsData({this.assets, this.pagination});

  factory AssetsData.fromJson(Map<String, dynamic> json) {
    return AssetsData(
      assets: (json['assets'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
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
      id: json['id'],
      assetName: json['assetName'],
      description: json['description'],
      uniqueId: json['uniqueId'],
      brand: json['brand'],
      model: json['model'],
      serialNumber: json['serialNumber'],
      purchaseDate: json['purchaseDate'],
      cost: json['cost'],
      warrantyEndDate: json['warrantyEndDate'],
      status: json['status'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      assignedUser: json['assignedUser'] != null
          ? AssignedUser.fromJson(json['assignedUser'])
          : null,
      company: json['company'] != null
          ? Company.fromJson(json['company'])
          : null,
      branch:
      json['branch'] != null ? Branch.fromJson(json['branch']) : null,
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
      id: json['id'],
      userName: json['userName'],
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
  final String? state;
  final String? city;

  Branch({this.id, this.branchName, this.state, this.city});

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
  final int? totalData;
  final int? page;
  final int? limit;
  final int? totalPages;

  Pagination({
    this.totalData,
    this.page,
    this.limit,
    this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      totalData: json['totalData'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}
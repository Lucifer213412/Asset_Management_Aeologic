class Department {
  final int id;
  final String name;
  final int branchId;

  Department({required this.id, required this.name, required this.branchId});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      name: json['name'],
      branchId: json['branchId'],
    );
  }
}
class DepartmentResponse {
  final int? statusCode;
  final String? message;
  final DepartmentDataWrapper? data;

  DepartmentResponse({
    this.statusCode,
    this.message,
    this.data,
  });

  factory DepartmentResponse.fromJson(Map<String, dynamic> json) {
    return DepartmentResponse(
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? DepartmentDataWrapper.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'message': message,
    'data': data?.toJson(),
  };
}

class DepartmentDataWrapper {
  final List<DepartmentData>? departments;
  final Pagination? pagination;

  DepartmentDataWrapper({this.departments, this.pagination});

  factory DepartmentDataWrapper.fromJson(Map<String, dynamic> json) {
    return DepartmentDataWrapper(
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => DepartmentData.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'departments': departments?.map((e) => e.toJson()).toList(),
    'pagination': pagination?.toJson(),
  };
}

class DepartmentData {
  final String? id;
  final String? departmentName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Branch? branch;
  final List<SimpleUser>? users;
  final List<Asset>? assets;

  DepartmentData({
    this.id,
    this.departmentName,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.users,
    this.assets,
  });

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      id: json['id'],
      departmentName: json['departmentName'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      branch:
      json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => SimpleUser.fromJson(e))
          .toList(),
      assets: (json['Asset'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'departmentName': departmentName,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'branch': branch?.toJson(),
    'users': users?.map((e) => e.toJson()).toList(),
    'Asset': assets?.map((e) => e.toJson()).toList(),
  };
}

class Branch {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;
  final String? companyId;

  Branch({
    this.id,
    this.branchName,
    this.state,
    this.city,
    this.companyId,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      companyId: json['companyId'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'branchName': branchName,
    'state': state,
    'city': city,
    'companyId': companyId,
  };
}

class SimpleUser {
  final String? id;
  final String? userName;
  final String? email;

  SimpleUser({this.id, this.userName, this.email});

  factory SimpleUser.fromJson(Map<String, dynamic> json) {
    return SimpleUser(
      id: json['id'],
      userName: json['userName'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userName': userName,
    'email': email,
  };
}

class Asset {
  final String? id;
  final String? assetName;
  final String? status;

  Asset({this.id, this.assetName, this.status});

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'assetName': assetName,
    'status': status,
  };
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
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
      mode: json['mode'],
    );
  }

  Map<String, dynamic> toJson() => {
    'total': total,
    'page': page,
    'limit': limit,
    'totalPages': totalPages,
    'mode': mode,
  };
}


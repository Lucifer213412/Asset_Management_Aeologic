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
  final bool? success;
  final String? message;
  final DepartmentDataWrapper? data;

  DepartmentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory DepartmentResponse.fromJson(Map<String, dynamic> json) {
    return DepartmentResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? DepartmentDataWrapper.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.toJson(),
  };
}

class DepartmentDataWrapper {
  final List<DepartmentData>? departments;
  final Pagination? pagination;

  DepartmentDataWrapper({
    this.departments,
    this.pagination,
  });

  factory DepartmentDataWrapper.fromJson(Map<String, dynamic> json) {
    return DepartmentDataWrapper(
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => DepartmentData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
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
  final List<Asset>? asset;

  DepartmentData({
    this.id,
    this.departmentName,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.users,
    this.asset,
  });

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      id: json['id'] as String?,
      departmentName: json['departmentName'] as String?,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => SimpleUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      asset: (json['Asset'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e as Map<String, dynamic>))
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
    'Asset': asset?.map((e) => e.toJson()).toList(),
  };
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

  Map<String, dynamic> toJson() => {
    'id': id,
    'branchName': branchName,
    //'branchLocation': branchLocation,
    'state': state,
    'city': city,
  };
}

class SimpleUser {
  final String? id;
  final String? userName;
  final String? email;

  SimpleUser({
    this.id,
    this.userName,
    this.email,
  });

  factory SimpleUser.fromJson(Map<String, dynamic> json) {
    return SimpleUser(
      id: json['id'] as String?,
      userName: json['userName'] as String?,
      email: json['email'] as String?,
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

  Asset({
    this.id,
    this.assetName,
    this.status,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'] as String?,
      assetName: json['assetName'] as String?,
      status: json['status'] as String?,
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
      total: json['total'] as int?,
      page: json['page'] as int?,
      limit: json['limit'] as int?,
      totalPages: json['totalPages'] as int?,
      mode: json['mode'] as String?,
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


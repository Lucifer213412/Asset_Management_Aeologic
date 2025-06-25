// class DummyBranch {
//   final int id;
//   final String name;
//   final String location;
//   final int organizationId;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//
//   DummyBranch({
//     required this.id,
//     required this.name,
//     required this.location,
//     required this.organizationId,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory DummyBranch.fromJson(Map<String, dynamic> json) {
//     return DummyBranch(
//       id: json['id'],
//       name: json['name'],
//       location: json['location'],
//       organizationId: json['organizationId'],
//       createdAt: DateTime.parse(json['createdAt']),
//       updatedAt: DateTime.parse(json['updatedAt']),
//     );
//   }
// }
class BranchResponse {
  final bool? success;
  final String? message;
  final BranchData? data;

  BranchResponse({
    this.success,
    this.message,
    this.data,
  });

  factory BranchResponse.fromJson(Map<String, dynamic> json) {
    return BranchResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? BranchData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.toJson(),
  };
}

class BranchData {
  final List<Branch>? branches;
  final Pagination? pagination;

  BranchData({
    this.branches,
    this.pagination,
  });

  factory BranchData.fromJson(Map<String, dynamic> json) {
    return BranchData(
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => Branch.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'branches': branches?.map((e) => e.toJson()).toList(),
    'pagination': pagination?.toJson(),
  };
}

class Branch {
  final String? id;
  final String? branchName;
  //final String? branchLocation;
  final String? state;
  final String? city;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Company? company;
  final List<Department>? departments;
  final List<SimpleUser>? users;
  final List<Asset>? assets;

  Branch({
    this.id,
    this.branchName,
    this.state,
    this.city,
    //this.branchLocation,
    this.createdAt,
    this.updatedAt,
    this.company,
    this.departments,
    this.users,
    this.assets,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] as String?,
      branchName: json['branchName'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      //branchLocation: json['branchLocation'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
      company: json['company'] != null
          ? Company.fromJson(json['company'])
          : null,
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => Department.fromJson(e))
          .toList(),
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => SimpleUser.fromJson(e))
          .toList(),
      assets: (json['assets'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'branchName': branchName,
    'state': state,
    'city': city,
    //'branchLocation': branchLocation,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'company': company?.toJson(),
    'departments': departments?.map((e) => e.toJson()).toList(),
    'users': users?.map((e) => e.toJson()).toList(),
    'assets': assets?.map((e) => e.toJson()).toList(),
  };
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
      id: json['id'] as String?,
      organizationName: json['organizationName'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'organizationName': organizationName,
  };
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
      id: json['id'] as String?,
      departmentName: json['departmentName'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'departmentName': departmentName,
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


class OrganizationByIdModel {
  final int statusCode;
  final String message;
  final OrganizationData data;

  OrganizationByIdModel({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory OrganizationByIdModel.fromJson(Map<String, dynamic> json) {
    return OrganizationByIdModel(
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: OrganizationData.fromJson(json['data'] ?? {}),
    );
  }
}

class OrganizationData {
  final List<OrganizationResult> organizations;
  final Pagination pagination;

  OrganizationData({
    required this.organizations,
    required this.pagination,
  });

  factory OrganizationData.fromJson(Map<String, dynamic> json) {
    return OrganizationData(
      organizations: (json['organizations'] as List<dynamic>?)
          ?.map((e) => OrganizationResult.fromJson(e))
          .toList() ??
          [],
      pagination: Pagination.fromJson(json['pagination'] ?? {}),
    );
  }
}

class Pagination {
  final int totalData;
  final int page;
  final int limit;
  final int totalPages;
  final String mode;

  Pagination({
    required this.totalData,
    required this.page,
    required this.limit,
    required this.totalPages,
    required this.mode,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      totalData: json['totalData'] ?? 0,
      page: json['page'] ?? 0,
      limit: json['limit'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      mode: json['mode'] ?? '',
    );
  }
}

class OrganizationResult {
  final String id;
  final String organizationName;
  final String? selectedDate;
  final String? createdAt;   // ✅ Add this
  // final String? updatedAt;   // ✅ Add this
  final List<Branch> branches;

  OrganizationResult({
    required this.id,
    required this.organizationName,
    this.selectedDate,
    this.createdAt,
    // this.updatedAt,
    required this.branches,
  });

  factory OrganizationResult.fromJson(Map<String, dynamic> json) {
    return OrganizationResult(
      id: json['id'] ?? '',
      organizationName: json['organizationName'] ?? '',
      selectedDate: json['selectedDate'],
      createdAt: json['createdAt'],   // ✅ Parse this
      // updatedAt: json['updatedAt'],   // ✅ Parse this
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => Branch.fromJson(e))
          .toList() ??
          [],
    );
  }
}


// class OrganizationResult {
//   final String id;
//   final String organizationName;
//   final List<Branch> branches;
//
//   OrganizationResult({
//     required this.id,
//     required this.organizationName,
//     required this.branches,
//   });
//
//   factory OrganizationResult.fromJson(Map<String, dynamic> json) {
//     return OrganizationResult(
//       id: json['id'] ?? '',
//       organizationName: json['organizationName'] ?? '',
//       branches: (json['branches'] as List<dynamic>?)
//           ?.map((e) => Branch.fromJson(e))
//           .toList() ??
//           [],
//     );
//   }
// }

class Branch {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;
  final List<Department> departments;
  final List<User> users;
  final List<Asset> assets;

  Branch({
    this.id,
    this.branchName,
    this.state,
    this.city,
    this.departments = const [],
    this.users = const [],
    this.assets = const [],
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => Department.fromJson(e))
          .toList() ??
          [],
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e))
          .toList() ??
          [],
      assets: (json['assets'] as List<dynamic>?)
          ?.map((e) => Asset.fromJson(e))
          .toList() ??
          [],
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

class User {
  final String? id;
  final String? userName;
  final String? email;

  User({this.id, this.userName, this.email});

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

  Asset({this.id, this.assetName, this.status});

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      status: json['status'],
    );
  }
}

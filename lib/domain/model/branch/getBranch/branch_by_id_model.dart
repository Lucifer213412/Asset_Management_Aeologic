class BranchByIdModel {
  final int? status;
  final bool? success;
  final String? message;
  final BranchData? data;

  BranchByIdModel({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory BranchByIdModel.fromJson(Map<String, dynamic> json) {
    return BranchByIdModel(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? BranchData.fromJson(json['data']) : null,
    );
  }
}

class BranchData {
  final BranchDetails? branch;

  BranchData({this.branch});

  factory BranchData.fromJson(Map<String, dynamic> json) {
    return BranchData(
      branch: json['branch'] != null ? BranchDetails.fromJson(json['branch']) : null,
    );
  }
}

class BranchDetails {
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

  BranchDetails({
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

  factory BranchDetails.fromJson(Map<String, dynamic> json) {
    return BranchDetails(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      departments: json['departments'] != null
          ? List<Department>.from(json['departments'].map((x) => Department.fromJson(x)))
          : [],
      users: json['users'] != null
          ? List<User>.from(json['users'].map((x) => User.fromJson(x)))
          : [],
      assets: json['assets'] != null
          ? List<Asset>.from(json['assets'].map((x) => Asset.fromJson(x)))
          : [],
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

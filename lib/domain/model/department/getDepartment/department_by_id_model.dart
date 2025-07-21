class DepartmentByIdModel {
  final int? status;
  final bool? success;
  final String? message;
  final DepartmentData? data;

  DepartmentByIdModel({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory DepartmentByIdModel.fromJson(Map<String, dynamic> json) {
    return DepartmentByIdModel(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? DepartmentData.fromJson(json['data']) : null,
    );
  }
}

class DepartmentData {
  final DepartmentDetails? department;

  DepartmentData({this.department});

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      department: json['department'] != null
          ? DepartmentDetails.fromJson(json['department'])
          : null,
    );
  }
}

class DepartmentDetails {
  final String? id;
  final String? departmentName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Branch? branch;
  final List<User>? users;
  final List<Asset>? assets;

  DepartmentDetails({
    this.id,
    this.departmentName,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.users,
    this.assets,
  });

  factory DepartmentDetails.fromJson(Map<String, dynamic> json) {
    return DepartmentDetails(
      id: json['id'],
      departmentName: json['departmentName'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      users: json['users'] != null
          ? List<User>.from(json['users'].map((x) => User.fromJson(x)))
          : [],
      assets: json['Asset'] != null
          ? List<Asset>.from(json['Asset'].map((x) => Asset.fromJson(x)))
          : [],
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

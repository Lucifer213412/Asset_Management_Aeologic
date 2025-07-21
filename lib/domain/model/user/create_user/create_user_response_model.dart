class CreateUserResponse {
  final int? statusCode;
  final String? message;
  final UserData? data;

  CreateUserResponse({
    this.statusCode,
    this.message,
    this.data,
  });

  factory CreateUserResponse.fromJson(Map<String, dynamic> json) {
    return CreateUserResponse(
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "message": message,
    "data": data?.toJson(),
  };
}

class UserData {
  final UserModel? user;

  UserData({this.user});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
  };
}

class UserModel {
  final String id;
  final String userName;
  final String phone;
  final String? isdCode;
  final String email;
  final String? image;
  final String userRole;
  final String status;
  final bool isEmailVerified;
  final bool deleted;
  final String? deletedAt;
  final String branchId;
  final String departmentId;
  final String companyId;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.userName,
    required this.phone,
    this.isdCode,
    required this.email,
    this.image,
    required this.userRole,
    required this.status,
    required this.isEmailVerified,
    required this.deleted,
    this.deletedAt,
    required this.branchId,
    required this.departmentId,
    required this.companyId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      userName: json['userName'] ?? '',
      phone: json['phone'] ?? '',
      isdCode: json['ISDCode'],
      email: json['email'] ?? '',
      image: json['image'],
      userRole: json['userRole'] ?? '',
      status: json['status'] ?? '',
      isEmailVerified: json['isEmailVerified'] ?? false,
      deleted: json['deleted'] ?? false,
      deletedAt: json['deletedAt'],
      branchId: json['branchId'] ?? '',
      departmentId: json['departmentId'] ?? '',
      companyId: json['companyId'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "userName": userName,
    "phone": phone,
    "ISDCode": isdCode,
    "email": email,
    "image": image,
    "userRole": userRole,
    "status": status,
    "isEmailVerified": isEmailVerified,
    "deleted": deleted,
    "deletedAt": deletedAt,
    "branchId": branchId,
    "departmentId": departmentId,
    "companyId": companyId,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}

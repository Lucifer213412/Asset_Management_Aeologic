class LoginResponse {
  final int? statusCode;
  final String? message;
  final LoginData? data;

  LoginResponse({this.statusCode, this.message, this.data});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class LoginData {
  final User? user;
  final Tokens? tokens;

  LoginData({this.user, this.tokens});

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      tokens: json['tokens'] != null ? Tokens.fromJson(json['tokens']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user?.toJson(),
      'tokens': tokens?.toJson(),
    };
  }
}

class User {
  final String? id;
  final String? userName;
  final String? phone;
  final String? isdCode;
  final String? email;
  final String? image;
  final String? userRole;
  final String? status;
  final bool? isEmailVerified;
  final bool? deleted;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? branchId;
  final String? departmentId;
  final String? companyId;

  User({
    this.id,
    this.userName,
    this.phone,
    this.isdCode,
    this.email,
    this.image,
    this.userRole,
    this.status,
    this.isEmailVerified,
    this.deleted,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.branchId,
    this.departmentId,
    this.companyId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      userName: json['userName'],
      phone: json['phone'],
      isdCode: json['ISDCode'],
      email: json['email'],
      image: json['image'],
      userRole: json['userRole'],
      status: json['status'],
      isEmailVerified: json['isEmailVerified'],
      deleted: json['deleted'],
      deletedAt: json['deletedAt'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      branchId: json['branchId'],
      departmentId: json['departmentId'],
      companyId: json['companyId'],
    );
  }

  //get profileImage => null; //Just for checking the profile image working or not!!

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'phone': phone,
      'ISDCode': isdCode,
      'email': email,
      'image': image,
      'userRole': userRole,
      'status': status,
      'isEmailVerified': isEmailVerified,
      'deleted': deleted,
      'deletedAt': deletedAt,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'branchId': branchId,
      'departmentId': departmentId,
      'companyId': companyId,
    };
  }
}

class Tokens {
  final Token? access;
  final Token? refresh;

  Tokens({this.access, this.refresh});

  factory Tokens.fromJson(Map<String, dynamic> json) {
    return Tokens(
      access: json['access'] != null ? Token.fromJson(json['access']) : null,
      refresh: json['refresh'] != null ? Token.fromJson(json['refresh']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access': access?.toJson(),
      'refresh': refresh?.toJson(),
    };
  }
}

class Token {
  final String? token;
  final String? expires;

  Token({this.token, this.expires});

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
      token: json['token'],
      expires: json['expires'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'expires': expires,
    };
  }
}

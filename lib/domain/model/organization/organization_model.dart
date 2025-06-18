// class DummyOrganization {
//   final int id;
//   final String name;
//
//   DummyOrganization({required this.id, required this.name});
// }
// // class OrganizationResponse {
// //   final bool? success;
// //   final String? message;
// //   final List<OrganizationList> data;
// //   final int? totalData;
// //   final int? page;
// //   final int? limit;
// //   final int? totalPages;
// //   final String? mode;
// //
// //   OrganizationResponse({
// //      this.success,
// //      this.message,
// //     required this.data,
// //      this.totalData,
// //      this.page,
// //      this.limit,
// //      this.totalPages,
// //      this.mode,
// //   });
// //
// //   factory OrganizationResponse.fromJson(Map<String, dynamic> json) {
// //     return OrganizationResponse(
// //       success: json['success'] as bool,
// //       message: json['message'] as String,
// //       data: (json['data'] as List<dynamic>)
// //           .map((e) => OrganizationList.fromJson(e as Map<String, dynamic>))
// //           .toList(),
// //       totalData: json['totalData'] as int,
// //       page: json['page'] as int,
// //       limit: json['limit'] as int,
// //       totalPages: json['totalPages'] as int,
// //       mode: json['mode'] as String,
// //     );
// //   }
// //
// //   Map<String, dynamic> toJson() => {
// //     'success': success,
// //     'message': message,
// //     'data': data.map((e) => e.toJson()).toList(),
// //     'totalData': totalData,
// //     'page': page,
// //     'limit': limit,
// //     'totalPages': totalPages,
// //     'mode': mode,
// //   };
// // }
// // class OrganizationList {
// //   final String id;
// //   final String organizationName;
// //   final DateTime createdAt;
// //   final DateTime updatedAt;
// //   final List<Branch> branches;
// //
// //   OrganizationList({
// //     required this.id,
// //     required this.organizationName,
// //     required this.createdAt,
// //     required this.updatedAt,
// //     required this.branches,
// //   });
// //
// //   factory OrganizationList.fromJson(Map<String, dynamic> json) {
// //     return OrganizationList(
// //       id: json['id'] as String,
// //       organizationName: json['organizationName'] as String,
// //       createdAt: DateTime.parse(json['createdAt'] as String),
// //       updatedAt: DateTime.parse(json['updatedAt'] as String),
// //       branches: (json['branches'] as List<dynamic>)
// //           .map((e) => Branch.fromJson(e as Map<String, dynamic>))
// //           .toList(),
// //     );
// //   }
// //
// //   Map<String, dynamic> toJson() => {
// //     'id': id,
// //     'organizationName': organizationName,
// //     'createdAt': createdAt.toIso8601String(),
// //     'updatedAt': updatedAt.toIso8601String(),
// //     'branches': branches.map((e) => e.toJson()).toList(),
// //   };
// // }
// // class Branch {
// //   final String id;
// //   final String branchName;
// //   final String branchLocation;
// //   final List<Department> departments;
// //   final List<SimpleUser> users;
// //   final List<dynamic> assets; // Adjust this type if needed
// //
// //   Branch({
// //     required this.id,
// //     required this.branchName,
// //     required this.branchLocation,
// //     required this.departments,
// //     required this.users,
// //     required this.assets,
// //   });
// //
// //   factory Branch.fromJson(Map<String, dynamic> json) {
// //     return Branch(
// //       id: json['id'] as String,
// //       branchName: json['branchName'] as String,
// //       branchLocation: json['branchLocation'] as String,
// //       departments: (json['departments'] as List<dynamic>)
// //           .map((e) => Department.fromJson(e as Map<String, dynamic>))
// //           .toList(),
// //       users: (json['users'] as List<dynamic>)
// //           .map((e) => SimpleUser.fromJson(e as Map<String, dynamic>))
// //           .toList(),
// //       assets: json['assets'] as List<dynamic>,
// //     );
// //   }
// //
// //   Map<String, dynamic> toJson() => {
// //     'id': id,
// //     'branchName': branchName,
// //     'branchLocation': branchLocation,
// //     'departments': departments.map((e) => e.toJson()).toList(),
// //     'users': users.map((e) => e.toJson()).toList(),
// //     'assets': assets,
// //   };
// // }
// // class SimpleUser {
// //   final String id;
// //   final String userName;
// //   final String email;
// //
// //   SimpleUser({
// //     required this.id,
// //     required this.userName,
// //     required this.email,
// //   });
// //
// //   factory SimpleUser.fromJson(Map<String, dynamic> json) {
// //     return SimpleUser(
// //       id: json['id'] as String,
// //       userName: json['userName'] as String,
// //       email: json['email'] as String,
// //     );
// //   }
// //
// //   Map<String, dynamic> toJson() => {
// //     'id': id,
// //     'userName': userName,
// //     'email': email,
// //   };
// // }
// // class Department {
// //   final String id;
// //   final String departmentName;
// //
// //   Department({
// //     required this.id,
// //     required this.departmentName,
// //   });
// //
// //   factory Department.fromJson(Map<String, dynamic> json) {
// //     return Department(
// //       id: json['id'] as String,
// //       departmentName: json['departmentName'] as String,
// //     );
// //   }
// //
// //   Map<String, dynamic> toJson() => {
// //     'id': id,
// //     'departmentName': departmentName,
// //   };
// // }
// class OrganizationResponse {
//   final bool? success;
//   final String? message;
//   final List<OrganizationList> organizations;
//   final int? totalData;
//   final int? page;
//   final int? limit;
//   final int? totalPages;
//   final String? mode;
//
//   OrganizationResponse({
//     this.success,
//     this.message,
//     required this.organizations,
//     this.totalData,
//     this.page,
//     this.limit,
//     this.totalPages,
//     this.mode,
//   });
//
//   factory OrganizationResponse.fromJson(Map<String, dynamic> json) {
//     final data = json['data'] ?? {};
//     final pagination = data['pagination'] ?? {};
//
//     return OrganizationResponse(
//       success: json['statusCode'] == 200,
//       message: json['message'],
//       organizations: (data['organizations'] as List<dynamic>)
//           .map((e) => OrganizationList.fromJson(e as Map<String, dynamic>))
//           .toList(),
//       totalData: pagination['totalData'],
//       page: pagination['page'],
//       limit: pagination['limit'],
//       totalPages: pagination['totalPages'],
//       mode: pagination['mode'],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'statusCode': success == true ? 200 : null,
//     'message': message,
//     'data': {
//       'organizations': organizations.map((e) => e.toJson()).toList(),
//       'pagination': {
//         'totalData': totalData,
//         'page': page,
//         'limit': limit,
//         'totalPages': totalPages,
//         'mode': mode,
//       }
//     }
//   };
// }
//
// class OrganizationList {
//   final String id;
//   final String organizationName;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final List<Branch> branches;
//
//   OrganizationList({
//     required this.id,
//     required this.organizationName,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.branches,
//   });
//
//   factory OrganizationList.fromJson(Map<String, dynamic> json) {
//     return OrganizationList(
//       id: json['id'],
//       organizationName: json['organizationName'],
//       createdAt: DateTime.parse(json['createdAt']),
//       updatedAt: DateTime.parse(json['updatedAt']),
//       branches: (json['branches'] as List<dynamic>)
//           .map((e) => Branch.fromJson(e as Map<String, dynamic>))
//           .toList(),
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'organizationName': organizationName,
//     'createdAt': createdAt.toIso8601String(),
//     'updatedAt': updatedAt.toIso8601String(),
//     'branches': branches.map((e) => e.toJson()).toList(),
//   };
// }
//
// class Branch {
//   final String id;
//   final String branchName;
//   final String branchLocation;
//   final List<Department> departments;
//   final List<SimpleUser> users;
//   final List<Asset> assets;
//
//   Branch({
//     required this.id,
//     required this.branchName,
//     required this.branchLocation,
//     required this.departments,
//     required this.users,
//     required this.assets,
//   });
//
//   factory Branch.fromJson(Map<String, dynamic> json) {
//     return Branch(
//       id: json['id'],
//       branchName: json['branchName'],
//       branchLocation: json['branchLocation'],
//       departments: (json['departments'] as List<dynamic>)
//           .map((e) => Department.fromJson(e))
//           .toList(),
//       users: (json['users'] as List<dynamic>)
//           .map((e) => SimpleUser.fromJson(e))
//           .toList(),
//       assets: (json['assets'] as List<dynamic>)
//           .map((e) => Asset.fromJson(e))
//           .toList(),
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'branchName': branchName,
//     'branchLocation': branchLocation,
//     'departments': departments.map((e) => e.toJson()).toList(),
//     'users': users.map((e) => e.toJson()).toList(),
//     'assets': assets.map((e) => e.toJson()).toList(),
//   };
// }
//
// class Department {
//   final String id;
//   final String departmentName;
//
//   Department({
//     required this.id,
//     required this.departmentName,
//   });
//
//   factory Department.fromJson(Map<String, dynamic> json) {
//     return Department(
//       id: json['id'],
//       departmentName: json['departmentName'],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'departmentName': departmentName,
//   };
// }
//
// class SimpleUser {
//   final String id;
//   final String userName;
//   final String email;
//
//   SimpleUser({
//     required this.id,
//     required this.userName,
//     required this.email,
//   });
//
//   factory SimpleUser.fromJson(Map<String, dynamic> json) {
//     return SimpleUser(
//       id: json['id'],
//       userName: json['userName'],
//       email: json['email'],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'userName': userName,
//     'email': email,
//   };
// }
//
// class Asset {
//   final String id;
//   final String assetName;
//   final String status;
//
//   Asset({
//     required this.id,
//     required this.assetName,
//     required this.status,
//   });
//
//   factory Asset.fromJson(Map<String, dynamic> json) {
//     return Asset(
//       id: json['id'],
//       assetName: json['assetName'],
//       status: json['status'],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'assetName': assetName,
//     'status': status,
//   };
// }

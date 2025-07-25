// class CreateBranchResponse {
//   final int? status;
//   final bool? success;
//   final String? message;
//   final BranchData? data;
//
//   CreateBranchResponse({
//     this.status,
//     this.success,
//     this.message,
//     this.data,
//   });
//
//   factory CreateBranchResponse.fromJson(Map<String, dynamic> json) {
//     return CreateBranchResponse(
//       status: json['status'] as int?,
//       success: json['success'] as bool?,
//       message: json['message'] as String?,
//       data: json['data'] != null ? BranchData.fromJson(json['data']) : null,
//     );
//   }
// }
//
// class BranchData {
//   final Branch? branch;
//
//   BranchData({this.branch});
//
//   factory BranchData.fromJson(Map<String, dynamic> json) {
//     return BranchData(
//       branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
//     );
//   }
// }
//
// class Branch {
//   final String? id;
//   final String? branchName;
//   final String? branchLocation;
//   final String? companyId;
//   final bool? deleted;
//   final String? deletedAt;
//   final String? createdAt;
//   final String? updatedAt;
//
//   Branch({
//     this.id,
//     this.branchName,
//     this.branchLocation,
//     this.companyId,
//     this.deleted,
//     this.deletedAt,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Branch.fromJson(Map<String, dynamic> json) {
//     return Branch(
//       id: json['id'] as String?,
//       branchName: json['branchName'] as String?,
//       branchLocation: json['branchLocation'] as String?,
//       companyId: json['companyId'] as String?,
//       deleted: json['deleted'] as bool?,
//       deletedAt: json['deletedAt'] as String?,
//       createdAt: json['createdAt'] as String?,
//       updatedAt: json['updatedAt'] as String?,
//     );
//   }
// }

class CreateBranchResponse {
  final int? status;
  final bool? success;
  final String? message;
  final BranchData? data;

  CreateBranchResponse({
    this.status,
    this.success,
    this.message,
    this.data,
  });

  factory CreateBranchResponse.fromJson(Map<String, dynamic> json) {
    return CreateBranchResponse(
      status: json['statusCode'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? BranchData.fromJson(json['data']) : null,
    );
  }
}

class BranchData {
  final String? id;
  final String? branchName;
  final String? state;
  final String? city;
  final String? companyId;
  final bool? deleted;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  BranchData({
    this.id,
    this.branchName,
    this.state,
    this.city,
    this.companyId,
    this.deleted,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory BranchData.fromJson(Map<String, dynamic> json) {
    return BranchData(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      companyId: json['companyId'],
      deleted: json['deleted'],
      deletedAt: json['deletedAt'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}


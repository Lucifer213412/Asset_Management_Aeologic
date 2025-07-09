class AssignAssetRequest {
  final String? assetId;
  final String? userId;
  final String? companyId;
  final String? branchId;
  final String? departmentId;

  AssignAssetRequest({
    this.assetId,
    this.userId,
    this.companyId,
    this.branchId,
    this.departmentId,
  });

  factory AssignAssetRequest.fromJson(Map<String, dynamic> json) {
    return AssignAssetRequest(
      assetId: json['assetId'] as String?,
      userId: json['userId'] as String?,
      companyId: json['companyId'] as String?,
      branchId: json['branchId'] as String?,
      departmentId: json['departmentId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'assetId': assetId,
      'userId': userId,
      'companyId': companyId,
      'branchId': branchId,
      'departmentId': departmentId,
    };
  }
}

class UpdateAssignAssetRequest {
  final String? assetId;
  final String? userId;
  final String? departmentId;

  UpdateAssignAssetRequest({
    this.assetId,
    this.userId,
    this.departmentId,
  });

  factory UpdateAssignAssetRequest.fromJson(Map<String, dynamic> json) {
    return UpdateAssignAssetRequest(
      assetId: json['assetId'] as String?,
      userId: json['userId'] as String?,
      departmentId: json['departmentId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'assetId': assetId,
      'userId': userId,
      'departmentId': departmentId,
    };
  }
}

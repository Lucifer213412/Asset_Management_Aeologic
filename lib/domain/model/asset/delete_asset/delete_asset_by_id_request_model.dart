class DeleteAssetRequest {
  final String departmentName;
  final String branchId;

  DeleteAssetRequest({
    required this.departmentName,
    required this.branchId,
  });

  factory DeleteAssetRequest.fromJson(Map<String, dynamic> json) {
    return DeleteAssetRequest(
      departmentName: json['departmentName'] ?? '',
      branchId: json['branchId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'departmentName': departmentName,
      'branchId': branchId,
    };
  }
}

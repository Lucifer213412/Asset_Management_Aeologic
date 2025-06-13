class UpdateBranchRequest {
  final String? branchName;
  final String? branchLocation;

  UpdateBranchRequest({
    this.branchName,
    this.branchLocation,
  });

  factory UpdateBranchRequest.fromJson(Map<String, dynamic> json) {
    return UpdateBranchRequest(
      branchName: json['branchName'] as String?,
      branchLocation: json['branchLocation'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branchName': branchName,
      'branchLocation': branchLocation,
    };
  }
}

class UpdateBranchRequest {
  final String? branchName;
  final String? state;
  final String? city;
  //final String? branchLocation;

  UpdateBranchRequest({
    this.branchName,
    this.state,
    this.city,
    //this.branchLocation,
  });

  factory UpdateBranchRequest.fromJson(Map<String, dynamic> json) {
    return UpdateBranchRequest(
      branchName: json['branchName'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      //branchLocation: json['branchLocation'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branchName': branchName,
      'state': state,
      'city': city,
      //'branchLocation': branchLocation,
    };
  }
}

// class CreateBranchRequestModel {
//   final String branchName;
//   final String branchLocation;
//   final String companyId;
//
//   CreateBranchRequestModel({
//     required this.branchName,
//     required this.branchLocation,
//     required this.companyId,
//   });
//
//   factory CreateBranchRequestModel.fromJson(Map<String, dynamic> json) {
//     return CreateBranchRequestModel(
//       branchName: json['branchName'] as String,
//       branchLocation: json['branchLocation'] as String,
//       companyId: json['companyId'] as String,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'branchName': branchName,
//       'branchLocation': branchLocation,
//       'companyId': companyId,
//     };
//   }
// }

class CreateBranchRequestModel {
  final String? branchName;
  final String? state;
  final String? city;
  final String? companyId;

  CreateBranchRequestModel({
    this.branchName,
    this.state,
    this.city,
    this.companyId,
  });

  factory CreateBranchRequestModel.fromJson(Map<String, dynamic> json) {
    return CreateBranchRequestModel(
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
      companyId: json['companyId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branchName': branchName,
      'state': state,
      'city': city,
      'companyId': companyId,
    };
  }
}


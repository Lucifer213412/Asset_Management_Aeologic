class UpdateAssetRequest {
  final String? assetName;
  final String? uniqueId;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final String? status;
  final String? description;
  final String? branchId;
  final String? departmentId;
  final String? companyId;

  UpdateAssetRequest({
    this.assetName,
    this.uniqueId,
    this.brand,
    this.model,
    this.serialNumber,
    this.status,
    this.description,
    this.branchId,
    this.departmentId,
    this.companyId,
  });

  factory UpdateAssetRequest.fromJson(Map<String, dynamic> json) {
    return UpdateAssetRequest(
      assetName: json['assetName'] as String?,
      uniqueId: json['uniqueId'] as String?,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      serialNumber: json['serialNumber'] as String?,
      status: json['status'] as String?,
      description: json['description'] as String?,
      branchId: json['branchId'] as String?,
      departmentId: json['departmentId'] as String?,
      companyId: json['companyId'] as String?,
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'assetName': assetName,
  //     'uniqueId': uniqueId,
  //     'brand': brand,
  //     'model': model,
  //     'serialNumber': serialNumber,
  //     'status': status,
  //     'description': description,
  //     'branchId': branchId,
  //     'departmentId': departmentId,
  //     'companyId': companyId,
  //   };
  // }

  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> json = {
  //     'assetName': assetName,
  //     'uniqueId': uniqueId,
  //     'brand': brand,
  //     'model': model,
  //     'serialNumber': serialNumber,
  //     'status': status,
  //     'description': description,
  //   };
  //
  //   if (branchId != null) {
  //     json['branch'] = {
  //       'connect': {'id': branchId}
  //     };
  //   }
  //
  //   if (departmentId != null) {
  //     json['department'] = {
  //       'connect': {'id': departmentId}
  //     };
  //   }
  //
  //   if (companyId != null) {
  //     json['company'] = {
  //       'connect': {'id': companyId}
  //     };
  //   }
  //
  //   return json;
  // }


Map<String, dynamic> toJson() {
  return {
    'assetName': assetName,
    'uniqueId': uniqueId,
    'brand': brand,
    'model': model,
    'serialNumber': serialNumber,
    'status': status,
    'description': description,
    'branchId': branchId,
    'departmentId': departmentId,
    'companyId': companyId,
  };
}




}

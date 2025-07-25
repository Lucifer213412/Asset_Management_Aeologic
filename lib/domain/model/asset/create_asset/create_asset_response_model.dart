class CreateAssetResponse {
  final int? status;
  // final bool? success;
  final String? message;
  final AssetData? data;

  CreateAssetResponse({
    this.status,
    // this.success,
    this.message,
    this.data,
  });

  factory CreateAssetResponse.fromJson(Map<String, dynamic> json) {
    return CreateAssetResponse(
      status: json['statusCode'] as int?,
      // success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? AssetData.fromJson(json['data']) : null,
    );
  }
}

class AssetData {
  final Asset? asset;

  AssetData({this.asset});

  factory AssetData.fromJson(Map<String, dynamic> json) {
    return AssetData(
      asset: json['asset'] != null ? Asset.fromJson(json['asset']) : null,
    );
  }
}

class Asset {
  final String? id;
  final String? assetName;
  final String? description;
  final String? uniqueId;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final String? status;
  final String? assignedToUserId;
  final String? branchId;
  final String? departmentId;
  final String? companyId;
  final bool? deleted;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String? purchaseDate;
  final String? cost;
  final String? warrantyEndDate;

  Asset({
    this.id,
    this.assetName,
    this.description,
    this.uniqueId,
    this.brand,
    this.model,
    this.serialNumber,
    this.status,
    this.assignedToUserId,
    this.branchId,
    this.departmentId,
    this.companyId,
    this.deleted,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.purchaseDate,
    this.cost,
    this.warrantyEndDate,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'] as String?,
      assetName: json['assetName'] as String?,
      description: json['description'] as String?,
      uniqueId: json['uniqueId'] as String?,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      serialNumber: json['serialNumber'] as String?,
      status: json['status'] as String?,
      assignedToUserId: json['assignedToUserId'] as String?,
      branchId: json['branchId'] as String?,
      departmentId: json['departmentId'] as String?,
      companyId: json['companyId'] as String?,
      deleted: json['deleted'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      deletedAt: json['deletedAt'] as String?,
      purchaseDate: json['purchaseDate'] as String?,
      cost: json['cost'] as String?,
      warrantyEndDate: json['warrantyEndDate'] as String?,
    );
  }
}

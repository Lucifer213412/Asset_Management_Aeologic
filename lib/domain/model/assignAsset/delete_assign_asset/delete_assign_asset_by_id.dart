class DeleteAssignAssetResponse {
  final int status;
  final bool success;
  final String message;
  final DeleteAssignAssetData? data;

  DeleteAssignAssetResponse({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  factory DeleteAssignAssetResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAssignAssetResponse(
      status: json['status'],
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? DeleteAssignAssetData.fromJson(json['data']) : null,
    );
  }
}

class DeleteAssignAssetData {
  final AssignmentContainer? assignment;

  DeleteAssignAssetData({this.assignment});

  factory DeleteAssignAssetData.fromJson(Map<String, dynamic> json) {
    return DeleteAssignAssetData(
      assignment: json['assignment'] != null
          ? AssignmentContainer.fromJson(json['assignment'])
          : null,
    );
  }
}

class AssignmentContainer {
  final Assignment? assignment;
  final Asset? asset;

  AssignmentContainer({this.assignment, this.asset});

  factory AssignmentContainer.fromJson(Map<String, dynamic> json) {
    return AssignmentContainer(
      assignment: json['assignment'] != null ? Assignment.fromJson(json['assignment']) : null,
      asset: json['asset'] != null ? Asset.fromJson(json['asset']) : null,
    );
  }
}

class Assignment {
  final String id;
  final String assetId;
  final String userId;
  final bool deleted;
  final String? deletedAt;
  final String assignedAt;
  final String status;

  Assignment({
    required this.id,
    required this.assetId,
    required this.userId,
    required this.deleted,
    this.deletedAt,
    required this.assignedAt,
    required this.status,
  });

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'],
      assetId: json['assetId'],
      userId: json['userId'],
      deleted: json['deleted'],
      deletedAt: json['deletedAt'],
      assignedAt: json['assignedAt'],
      status: json['status'],
    );
  }
}

class Asset {
  final String id;
  final String assetName;
  final String description;
  final String uniqueId;
  final String brand;
  final String model;
  final String serialNumber;
  final String status;
  final DateTime? purchaseDate;
  final double? cost;
  final DateTime? warrantyEndDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? assignedToUserId;
  final String? branchId;
  final String? departmentId;
  final bool? deleted;
  final String? deletedAt;
  final String? companyId;

  Asset({
    required this.id,
    required this.assetName,
    required this.description,
    required this.uniqueId,
    required this.brand,
    required this.model,
    required this.serialNumber,
    required this.status,
    this.purchaseDate,
    this.cost,
    this.warrantyEndDate,
    required this.createdAt,
    required this.updatedAt,
    this.assignedToUserId,
    this.branchId,
    this.departmentId,
    this.deleted,
    this.deletedAt,
    this.companyId,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'],
      assetName: json['assetName'],
      description: json['description'],
      uniqueId: json['uniqueId'],
      brand: json['brand'],
      model: json['model'],
      serialNumber: json['serialNumber'],
      status: json['status'],
      purchaseDate: json['purchaseDate'] != null ? DateTime.tryParse(json['purchaseDate']) : null,
      cost: json['cost'] != null ? double.tryParse(json['cost'].toString()) : null,
      warrantyEndDate: json['warrantyEndDate'] != null ? DateTime.tryParse(json['warrantyEndDate']) : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      assignedToUserId: json['assignedToUserId'],
      branchId: json['branchId'],
      departmentId: json['departmentId'],
      deleted: json['deleted'],
      deletedAt: json['deletedAt'],
      companyId: json['companyId'],
    );
  }
}

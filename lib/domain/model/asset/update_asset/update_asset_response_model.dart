class UpdateAssetResponse {
  final int status;
  // final bool success;
  final String message;
  final AssetData? data;

  UpdateAssetResponse({
    required this.status,
    // required this.success,
    required this.message,
    this.data,
  });

  factory UpdateAssetResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAssetResponse(
      status: json['statusCode'],
      // success: json['success'],
      message: json['message'],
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
  final Company? company;
  final Branch? branch;
  final Department? department;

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
    this.company,
    this.branch,
    this.department,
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
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      department: json['department'] != null ? Department.fromJson(json['department']) : null,
    );
  }
}

class Company {
  final String id;
  final String organizationName;

  Company({
    required this.id,
    required this.organizationName,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      organizationName: json['organizationName'],
    );
  }
}
class Branch {
  final String id;
  final String branchName;
  final String state;
  final String city;

  Branch({
    required this.id,
    required this.branchName,
    required this.state,
    required this.city,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      branchName: json['branchName'],
      state: json['state'],
      city: json['city'],
    );
  }
}

class Department {
  final String id;
  final String departmentName;

  Department({
    required this.id,
    required this.departmentName,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      departmentName: json['departmentName'],
    );
  }
}

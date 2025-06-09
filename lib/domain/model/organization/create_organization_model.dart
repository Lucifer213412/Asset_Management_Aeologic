class CreateOrganizationResponse {
  final int? statusCode;
  final String? message;
  final CreatedOrganizationData? data;

  CreateOrganizationResponse({
    this.statusCode,
    this.message,
    this.data,
  });

  factory CreateOrganizationResponse.fromJson(Map<String, dynamic> json) {
    return CreateOrganizationResponse(
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? CreatedOrganizationData.fromJson(json['data'])
          : null,
    );
  }
}

class CreatedOrganizationData {
  final Organization? organization;

  CreatedOrganizationData({this.organization});

  factory CreatedOrganizationData.fromJson(Map<String, dynamic> json) {
    return CreatedOrganizationData(
      organization: json['organization'] != null
          ? Organization.fromJson(json['organization'])
          : null,
    );
  }
}

class Organization {
  final String? id;
  final String? organizationName;
  final bool? deleted;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  Organization({
    this.id,
    this.organizationName,
    this.deleted,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id'] as String?,
      organizationName: json['organizationName'] as String?,
      deleted: json['deleted'] as bool?,
      deletedAt: json['deletedAt'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );
  }
}

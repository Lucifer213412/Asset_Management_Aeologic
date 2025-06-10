class CreateOrganizationRequest {
  final String organizationName;

  CreateOrganizationRequest({
    required this.organizationName,
  });

  // Factory constructor for creating instance from JSON
  factory CreateOrganizationRequest.fromJson(Map<String, dynamic> json) {
    return CreateOrganizationRequest(
      organizationName: json['organizationName'] as String,
    );
  }

  // Method for converting instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'organizationName': organizationName,
    };
  }

  // Override toString for better debugging
  @override
  String toString() {
    return 'CreateOrganizationRequest{organizationName: $organizationName}';
  }
}
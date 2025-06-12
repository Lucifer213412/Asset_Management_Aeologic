class StandardOrganizationRequest {
  final String organizationName;

  StandardOrganizationRequest({
    required this.organizationName,
  });

  // Factory constructor for creating instance from JSON
  factory StandardOrganizationRequest.fromJson(Map<String, dynamic> json) {
    return StandardOrganizationRequest(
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
class DeleteAssetResponse {
  final int status;
  // final bool success;
  final String message;
  final dynamic data; // `null`, so using dynamic or Object? is safe

  DeleteAssetResponse({
    required this.status,
    // required this.success,
    required this.message,
    this.data,
  });

  factory DeleteAssetResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAssetResponse(
      status: json['statusCode'],
      // success: json['success'],
      message: json['message'],
      data: json['data'],
    );
  }
}

class StandardDeleteResponse {
  final int statusCode;
  final String message;
  final DeletedData? data;

  StandardDeleteResponse({
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory StandardDeleteResponse.fromJson(Map<String, dynamic> json) {
    return StandardDeleteResponse(
      statusCode: json['statusCode'] ?? 0,
      message: json['message'],
      data: json['data'] != null ? DeletedData.fromJson(json['data']) : null,
    );
  }
}

class DeletedData {
  final int deletedCount;

  DeletedData({required this.deletedCount});

  factory DeletedData.fromJson(Map<String, dynamic> json) {
    return DeletedData(
      deletedCount: json['deletedCount'],
    );
  }
}

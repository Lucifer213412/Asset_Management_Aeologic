class DashboardResponse {
  final String? status;
  final String? message;
  final DashboardData? data;

  DashboardResponse({
    this.status,
    this.message,
    this.data,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    return DashboardResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? DashboardData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}


class DashboardData {
  final int? users;
  final int? organizations;
  final int? branches;
  final int? departments;
  final int? assets;

  DashboardData({
    this.users,
    this.organizations,
    this.branches,
    this.departments,
    this.assets,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      users: json['users'] as int?,
      organizations: json['organizations'] as int?,
      branches: json['branches'] as int?,
      departments: json['departments'] as int?,
      assets: json['assets'] as int?,
    );
  }
}


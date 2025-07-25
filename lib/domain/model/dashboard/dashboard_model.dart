class DashboardResponse {
  final int? status;
  final String? message;
  final DashboardData? data;

  DashboardResponse({
    this.status,
    this.message,
    this.data,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    return DashboardResponse(
      status: json['statusCode'] as int?, // API key is 'statusCode'
      message: json['message'] as String?,
      data: json['data'] != null
          ? DashboardData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': status, // match API format
      'message': message,
      'data': data?.toJson(),
    };
  }
}


class  DashboardData {
  final DashboardCounts? counts;

  DashboardData({this.counts});

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      counts: json['counts'] != null
          ? DashboardCounts.fromJson(json['counts'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'counts': counts?.toJson(),
    };
  }
}

class DashboardCounts {
  final int? users;
  final int? organizations;
  final int? branches;
  final int? departments;
  final int? assets;

  DashboardCounts({
    this.users,
    this.organizations,
    this.branches,
    this.departments,
    this.assets,
  });

  factory DashboardCounts.fromJson(Map<String, dynamic> json) {
    return DashboardCounts(
      users: json['users'] as int?,
      organizations: json['organizations'] as int?,
      branches: json['branches'] as int?,
      departments: json['departments'] as int?,
      assets: json['assets'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'users': users,
      'organizations': organizations,
      'branches': branches,
      'departments': departments,
      'assets': assets,
    };
  }
}

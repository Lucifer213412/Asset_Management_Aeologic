class Department {
  final int id;
  final String name;
  final int branchId;

  Department({required this.id, required this.name, required this.branchId});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      name: json['name'],
      branchId: json['branchId'],
    );
  }
}
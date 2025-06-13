import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/domain/model/department/getDepartment/department_model.dart';
import 'package:flutter/material.dart';

class DepartmentTile extends StatelessWidget {
  final Department department;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const DepartmentTile({
    required this.department,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(department.name),
      subtitle: Text('${AppString.branchId} ${department.branchId}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
          IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
        ],
      ),
    );
  }
}

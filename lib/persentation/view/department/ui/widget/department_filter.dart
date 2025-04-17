import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class DepartmentFilterSheet extends StatelessWidget {
  const DepartmentFilterSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final orgController = Get.put(OrganizationController());
    final branchController = Get.put(BranchController());
    final deptController = Get.put(DepartmentController());

    final selectedOrg = RxnInt();
    final selectedBranch = RxnInt();
    DateTime? startDate;
    DateTime? endDate;

    if (orgController.organizationList.isEmpty) {
      orgController.fetchData();
    }

    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(AppString.filterDepartment, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: startDate ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now(),
                          );
                          if (date != null) setState(() => startDate = date);
                        },
                        child: Text(startDate == null
                            ? AppString.startDate
                            : '${AppString.start} ${startDate!.toLocal()}'.split(' ')[0]),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: endDate ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now(),
                          );
                          if (date != null) setState(() => endDate = date);
                        },
                        child: Text(endDate == null
                            ? AppString.endDate
                            : '${AppString.end} ${endDate!.toLocal()}'.split(' ')[0]),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Obx(() => DropdownButtonFormField<int>(
                  value: selectedOrg.value,
                  decoration: const InputDecoration(labelText: AppString.selectOrganization),
                  items: orgController.organizationList.map((org) {
                    return DropdownMenuItem(
                      value: org.id,
                      child: Text(org.name),
                    );
                  }).toList(),
                  onChanged: (val) async {
                    selectedOrg.value = val;
                    selectedBranch.value = null;
                    branchController.selectedOrgId.value = val;
                    await branchController.fetchBranches(useFilters: true);
                  },
                )),
                const SizedBox(height: 10),

                Obx(() {
                  if (branchController.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if ( branchController.selectedOrgId.value == null) {
                    return const Text(AppString.pleaseSelectOrganization, style: TextStyle(color: Colors.red));
                  } else

                  if (branchController.filteredBranches.isEmpty) {
                    return const Text(AppString.noBranches, style: TextStyle(color: Colors.red));
                  }

                  return DropdownButtonFormField<int>(
                    value: selectedBranch.value,
                    decoration: const InputDecoration(labelText: 'Select Branch'),
                    items: branchController.filteredBranches.map((branch) {
                      return DropdownMenuItem(
                        value: branch.id,
                        child: Text(branch.name),
                      );
                    }).toList(),
                    onChanged: (val) => selectedBranch.value = val,
                  );
                }),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Get.back();
                        deptController.startDate.value = startDate;
                        deptController.endDate.value = endDate;
                        deptController.selectedOrgId.value = selectedOrg.value;
                        deptController.selectedBranchId.value = selectedBranch.value;
                        deptController.applyFilters();
                      },
                      icon: const Icon(Icons.filter_alt),
                      label: const Text(AppString.applyFilter),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        deptController.clearFilters();
                      },
                      child: const Text(AppString.clearFilter),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

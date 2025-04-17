import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void showBranchFilterBottomSheet() async {
  final branchController = Get.put(BranchController());
  final orgController = Get.put(OrganizationController());

  await orgController.fetchData();

  DateTime? tempStart = branchController.startDate.value;
  DateTime? tempEnd = branchController.endDate.value;
  int? tempOrg = branchController.selectedOrgId.value;

  Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setState) => Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Filter Branches", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: tempStart ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) setState(() => tempStart = date);
                    },
                    child: Text(tempStart == null
                        ? 'Start Date'
                        : 'Start: ${tempStart!.toLocal().toString().split(' ')[0]}'),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: tempEnd ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) setState(() => tempEnd = date);
                    },
                    child: Text(tempEnd == null
                        ? 'End Date'
                        : 'End: ${tempEnd!.toLocal().toString().split(' ')[0]}'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: tempOrg,
              items: orgController.organizationList
                  .map((org) =>
                  DropdownMenuItem(value: org.id, child: Text(org.name)))
                  .toList(),
              onChanged: (val) => setState(() => tempOrg = val),
              decoration: const InputDecoration(labelText: 'Select Organization'),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.filter_alt),
                    label: const Text("Apply Filter"),
                    onPressed: () {
                      branchController.startDate.value = tempStart;
                      branchController.endDate.value = tempEnd;
                      branchController.selectedOrgId.value = tempOrg;
                      branchController.applyFilters();
                      Get.back();
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.clear),
                    label: const Text("Clear"),
                    onPressed: () {
                      branchController.clearFilters();
                      Get.back();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

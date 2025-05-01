import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void showBranchFilterBottomSheet() async {
  final branchController = Get.put(BranchController());
  final orgController = Get.put(OrganizationController());

//  if (orgController.organizationList.isEmpty) {
    await orgController.fetchData();
 // }

  DateTime? tempStart = branchController.startDate.value;
  DateTime? tempEnd = branchController.endDate.value;
  int? tempOrg = branchController.selectedOrgId.value;

  Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const Text(
                    "Filter Branches",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.blue.shade800,
                            backgroundColor: Colors.blue.shade50,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: tempStart ?? DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now(),
                            );
                            if (date != null) setState(() => tempStart = date);
                          },
                          child: Text(
                            tempStart == null
                                ? 'Start Date'
                                : 'Start: ${formatDate(tempStart!)}',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.blue.shade800,
                            backgroundColor: Colors.blue.shade50,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: tempEnd ?? DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now(),
                            );
                            if (date != null) setState(() => tempEnd = date);
                          },
                          child: Text(
                            tempEnd == null
                                ? 'End Date'
                                : 'End: ${formatDate(tempEnd!)}',
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<int>(
                    value: tempOrg,
                    items: orgController.organizationList
                        .map((org) => DropdownMenuItem(
                      value: org.id,
                      child: Text(org.name),
                    ))
                        .toList(),
                    onChanged: (val) => setState(() => tempOrg = val),
                    decoration: InputDecoration(
                      labelText: 'Select Organization',
                      filled: true,
                      fillColor: Colors.blue.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: const Icon(Icons.filter_alt),
                          label: const Text("Apply Filter"),
                          onPressed: () {
                            if (tempStart == null && tempEnd == null && tempOrg == null) {
                              Get.snackbar(
                                'No Filters Applied',
                                'Please select at least one filter option (Start Date, End Date, or Organization).',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.redAccent,
                                colorText: Colors.white,
                                margin: const EdgeInsets.all(16),
                              );
                              return;
                            }

                            branchController.startDate.value = tempStart;
                            branchController.endDate.value = tempEnd;
                            branchController.selectedOrgId.value = tempOrg;
                            branchController.applyFilters();
                            Get.back();
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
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
        );
      },
    ),
    isScrollControlled: true,
  );
}

/// Helper for date formatting
String formatDate(DateTime date) {
  return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
}

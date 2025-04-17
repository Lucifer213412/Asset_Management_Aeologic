import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/persentation/view/branch/ui/widget/branch_bottom_sheet.dart';
import 'package:assest_managment/persentation/view/branch/ui/widget/branch_filter.dart';
import 'package:assest_managment/persentation/view/branch/ui/widget/reusable_button.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BranchPage extends StatelessWidget {
  const BranchPage({super.key});

  // void _showDeleteBranchDialog(BuildContext context, Branch branch, BranchController controller) {
  //   Get.defaultDialog(
  //     title: "Delete Branch",
  //     content: Text("Are you sure you want to delete '${branch.name}'?"),
  //     textCancel: "Cancel",
  //     textConfirm: "Delete",
  //     confirmTextColor: Colors.white,
  //     onConfirm: () {
  //       controller.deleteBranchById(branch.id);
  //       Get.back();
  //     },
  //       onCancel: (){
  //         controller.selectedIds.clear();
  //         Get.back();
  //
  //       }
  //   );
  // }

  // void _showDeleteSelectedDialog(BuildContext context, BranchController controller) {
  //   Get.defaultDialog(
  //     title: "Delete Selected",
  //     content: const Text("Are you sure you want to delete selected branches?"),
  //     textCancel: "Cancel",
  //     textConfirm: "Delete All",
  //     confirmTextColor: Colors.white,
  //     onConfirm: () {
  //       controller.deleteSelectedBranches();
  //       Get.back();
  //     },
  //     onCancel: (){
  //       controller.selectedIds.clear();
  //       Get.back();
  //
  //     }
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BranchController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppString.branches),
        actions: const [
          IconButton(
            icon: Icon(Icons.filter_alt),
            onPressed: showBranchFilterBottomSheet,
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final branches = controller.filteredBranches;
        if (branches.isEmpty) {
          return const Center(child: Text(AppString.noBranch));
        }

        return Column(
          children: [
            CheckboxListTile(
              title: const Text(AppString.selectAll),
              value: controller.selectedIds.length == branches.length,
              onChanged: (val) => controller.toggleSelectAll(val ?? false),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: branches.length,
                itemBuilder: (_, index) {
                  final b = branches[index];
                  return ListTile(
                    leading: Checkbox(
                      value: controller.selectedIds.contains(b.id),
                      onChanged: (_) => controller.toggleSelection(b.id),
                    ),
                    title: Text(b.name),
                    subtitle: Text(b.location),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () =>
                              showCreateBranchDialog(isEdit: true, branch: b),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            DialogsBox.showDeleteSelectedDialog(context: context, name: b.name, onConfirm: (){
                              controller.deleteBranchById(b.id);
                              Get.back();
                            }, onCancel: (){
                              controller.selectedIds.clear();
                              Get.back();
                            }, title: AppString.branch, subtitle: '');
                          },
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
            if (controller.selectedIds.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(10),
                child: ReusableButton(
                  text: AppString.deleteSelected,
                  icon: Icons.delete,
                  color: Colors.red,
                  onPressed: () => DialogsBox.showDeleteAllDialog(context: context, onConfirm: () { controller.deleteSelectedBranches(); }, onCancel: () {
                    controller.selectedIds.clear();
                  }, title: AppString.branches, subtitle: ''),
                ),
              ),
          ],
        );
      }),
      floatingActionButton: Obx(() => FloatingActionButton(
        onPressed: controller.isLoading.value
            ? null
            : () => showCreateBranchDialog(),
        child: controller.isLoading.value
            ? const CircularProgressIndicator(color: Colors.white)
            : const Icon(Icons.add),
      )),
    );
  }
}

// Future<void> showCreateBranchDialog({bool isEdit = false, Branch? branch}) async {
//   final branchController = Get.find<BranchController>();
//   final orgController = Get.put(OrganizationController());
//
//   final nameCtrl = TextEditingController(text: branch?.name ?? '');
//   final locCtrl = TextEditingController(text: branch?.location ?? '');
//   final selectedOrg = RxnInt(branch?.organizationId); // Prefill if editing
//
//   if (!isEdit) {
//     await orgController.fetchData();
//   }
//
//   Get.dialog(
//     AlertDialog(
//       title: Text(isEdit ? 'Edit Branch' : 'Create Branch'),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CustomTextField(label: 'Branch Name', controller: nameCtrl),
//             const SizedBox(height: 10),
//             CustomTextField(label: 'Location', controller: locCtrl),
//             const SizedBox(height: 10),
//             if (!isEdit)
//               Obx(() => DropdownButtonFormField<int>(
//                 value: selectedOrg.value,
//                 items: orgController.organizationList.map((org) {
//                   return DropdownMenuItem(value: org.id, child: Text(org.name));
//                 }).toList(),
//                 onChanged: (val) => selectedOrg.value = val,
//                 decoration: const InputDecoration(labelText: 'Select Organization'),
//               )),
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(onPressed: () => Get.back(), child: const Text("Cancel")),
//         ElevatedButton(
//           onPressed: () {
//             if (nameCtrl.text.isEmpty || locCtrl.text.isEmpty || (!isEdit && selectedOrg.value == null)) {
//               Get.snackbar('Error', 'All fields are required');
//               return;
//             }
//             if (isEdit) {
//               branchController.editBranch(branch!.id, nameCtrl.text.trim(), locCtrl.text.trim());
//             } else {
//               branchController.addBranch(nameCtrl.text.trim(), locCtrl.text.trim(), selectedOrg.value!);
//             }
//             Get.back();
//           },
//           child: Text(isEdit ? 'Update' : 'Create'),
//         ),
//       ],
//     ),
//   );
// }

// void showBranchFilterBottomSheet() async {
//   final branchController = Get.find<BranchController>();
//   final orgController = Get.put(OrganizationController());
//
//   await orgController.fetchData();
//
//   // 🔒 Temp values for holding filter inputs locally
//   DateTime? tempStartDate = branchController.startDate.value;
//   DateTime? tempEndDate = branchController.endDate.value;
//   int? tempOrgId = branchController.selectedOrgId.value;
//
//   Get.bottomSheet(
//     StatefulBuilder(
//       builder: (context, setState) => Container(
//         padding: const EdgeInsets.all(16),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text("Filter Branches", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 16),
//
//             // 📅 Date Range Pickers
//             Row(
//               children: [
//                 Expanded(
//                   child: TextButton(
//                     onPressed: () async {
//                       final date = await showDatePicker(
//                         context: context,
//                         initialDate: tempStartDate ?? DateTime.now(),
//                         firstDate: DateTime(2020),
//                         lastDate: DateTime.now(),
//                       );
//                       if (date != null) setState(() => tempStartDate = date);
//                     },
//                     child: Text(
//                       tempStartDate == null
//                           ? 'Start Date'
//                           : 'Start: ${tempStartDate!.toLocal().toString().split(' ')[0]}',
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: TextButton(
//                     onPressed: () async {
//                       final date = await showDatePicker(
//                         context: context,
//                         initialDate: tempEndDate ?? DateTime.now(),
//                         firstDate: DateTime(2020),
//                         lastDate: DateTime.now(),
//                       );
//                       if (date != null) setState(() => tempEndDate = date);
//                     },
//                     child: Text(
//                       tempEndDate == null
//                           ? 'End Date'
//                           : 'End: ${tempEndDate!.toLocal().toString().split(' ')[0]}',
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 12),
//
//             // 🏢 Organization Dropdown
//             DropdownButtonFormField<int>(
//               value: tempOrgId,
//               items: orgController.organizationList.map((org) {
//                 return DropdownMenuItem(value: org.id, child: Text(org.name));
//               }).toList(),
//               onChanged: (val) => setState(() => tempOrgId = val),
//               decoration: const InputDecoration(
//                 labelText: 'Select Organization',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             Row(
//               children: [
//                 // ✅ Apply Filter Button
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.filter_alt),
//                     label: const Text("Apply Filter"),
//                     onPressed: () {
//                       branchController.startDate.value = tempStartDate;
//                       branchController.endDate.value = tempEndDate;
//                       branchController.selectedOrgId.value = tempOrgId;
//
//                       branchController.applyFilters();
//                       Get.back();
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 // ❌ Clear Filter Button
//                 Expanded(
//                   child: OutlinedButton.icon(
//                     icon: const Icon(Icons.clear),
//                     label: const Text("Clear"),
//                     onPressed: () {
//                       branchController.clearFilters();
//                       Get.back();
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     ),
//     isScrollControlled: true,
//   );
// }

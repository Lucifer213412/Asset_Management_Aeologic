// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
// import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
//
// void showBranchFilterBottomSheet() async {
//   final branchController = Get.put(BranchController());
//   final orgController = Get.put(OrganizationController());
//
// //  if (orgController.organizationList.isEmpty) {
//     orgController.getAllOrganizations();
//  // }
//
//   DateTime? tempStart = branchController.startDate.value;
//   DateTime? tempEnd = branchController.endDate.value;
//   String? tempOrg = branchController.selectedOrgId.value;
//
//
//   String? tempBranchName = await SharedPreference.getString("branchName") ?? '';
//   TextEditingController branchSearchController =
//   TextEditingController(text: tempBranchName);
//
//   Get.bottomSheet(
//     StatefulBuilder(
//       builder: (context, setState) {
//         return Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//           ),
//           child: Container(
//             padding: EdgeInsets.all(Dimensions.px16.r),
//             decoration:   BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(Dimensions.px20.r)),
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: Dimensions.px40.w,
//                     height: Dimensions.px4.h,
//                     margin: EdgeInsets.only(bottom: Dimensions.px16.h),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(Dimensions.px2.r),
//                     ),
//                   ),
//                   Text(
//                     AppString.filterBranches,
//                     style: TextStyle(
//                       fontSize: Dimensions.px18.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   // SizedBox(height: Dimensions.px20.h),
//                   //
//                   // //Adding Search functionality for checking code
//                   // TextFormField(
//                   //   controller: branchSearchController,
//                   //   decoration: InputDecoration(
//                   //     labelText: "Branch Name",
//                   //     filled: true,
//                   //     fillColor: Colors.blue.shade50,
//                   //     border: OutlineInputBorder(
//                   //       borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                   //     ),
//                   //   ),
//                   // ),
//                   SizedBox(height: Dimensions.px16.h),
//
//
//
//                   Row(
//                     children: [
//                       Expanded(
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             foregroundColor: Colors.blue.shade800,
//                             backgroundColor: Colors.blue.shade50,
//                             elevation: 0,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                             ),
//                           ),
//                           onPressed: () async {
//                             final date = await showDatePicker(
//                               context: context,
//                               initialDate: tempStart ?? DateTime.now(),
//                               firstDate: DateTime(2020),
//                               lastDate: DateTime.now(),
//                             );
//                             if (date != null) setState(() => tempStart = date);
//                           },
//                           child: Text(
//                             tempStart == null
//                                 ? AppString.startDate
//                                 : '${AppString.start} ${Helper.formatDate(tempStart!)}',
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: Dimensions.px10.w),
//                       Expanded(
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             foregroundColor: Colors.blue.shade800,
//                             backgroundColor: Colors.blue.shade50,
//                             elevation: 0,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                             ),
//                           ),
//                           onPressed: () async {
//                             final date = await showDatePicker(
//                               context: context,
//                               initialDate: tempEnd ?? DateTime.now(),
//                               firstDate: DateTime(2020),
//                               lastDate: DateTime.now(),
//                             );
//                             if (date != null) setState(() => tempEnd = date);
//                           },
//                           child: Text(
//                             tempEnd == null
//                                 ? AppString.endDate
//                                 : '${AppString.end} ${Helper.formatDate(tempEnd!)}',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   SizedBox(height: Dimensions.px20.h),
//                   // DropdownButtonFormField<int>(
//                   //   value: int.parse(tempOrg ?? '0'),
//                   //   items: orgController.organizationList.map((orgController)),
//                   //   onChanged: (val) => setState(() => tempOrg = val as String?),
//                   //   decoration: InputDecoration(
//                   //     labelText: AppString.selectOrganization,
//                   //     filled: true,
//                   //     fillColor: Colors.blue.shade50,
//                   //     border: OutlineInputBorder(
//                   //       borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                   //     ),
//                   //   ),
//                   // ),
//
//                   DropdownButtonFormField<int>(
//                     value: tempOrg != null ? int.tryParse(tempOrg!) : null,
//                     items: orgController.organizationList.map((org) {
//                       return DropdownMenuItem<int>(
//                         value: int.tryParse(org.id ?? '0'), // assuming org.id is String?
//                         child: Text(org.organizationName ?? ''),
//                       );
//                     }).toList(),
//                     onChanged: (val) {
//                       setState(() {
//                         tempOrg = val?.toString(); // store selected value as String
//                       });
//                     },
//                     decoration: InputDecoration(
//                       labelText: AppString.selectOrganization,
//                       filled: true,
//                       fillColor: Colors.blue.shade50,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                       ),
//                     ),
//                     validator: (val) => val == null ? AppString.pleaseSelectOrganization : null,
//                   ),
//
//
//                   SizedBox(height: Dimensions.px30.h),
//
//                   Row(
//                     children: [
//                       Expanded(
//                         child: ElevatedButton.icon(
//                           style: ElevatedButton.styleFrom(
//                             padding: EdgeInsets.symmetric(vertical: Dimensions.px14.h),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                             ),
//                           ),
//                           icon: const Icon(Icons.filter_alt),
//                           label: const Text(AppString.applyFilter),
//                           onPressed: () async {
//                             if (tempStart == null && tempEnd == null && tempOrg == null && branchSearchController.text.isEmpty) {
//                               Get.snackbar(
//                                 AppString.noFilterApplied,
//                                 AppString.pleaseSelectFilter,
//                                 snackPosition: SnackPosition.BOTTOM,
//                                 backgroundColor: Colors.redAccent,
//                                 colorText: Colors.white,
//                                 margin:  EdgeInsets.all(Dimensions.px16.r),
//                               );
//                               return;
//                             }
//
//                             branchController.startDate.value = tempStart;
//                             branchController.endDate.value = tempEnd;
//                             branchController.selectedOrgId.value = tempOrg;
//                             final name = branchSearchController.text.trim();
//                             SharedPreference.setString("branchName", name);
//                             branchController.branchNameFilter.value = name;
//
//                             // ✅ Apply filters
//                             branchController.applyFilters();
//
//                             // SharedPreference.setString("branchName", branchSearchController.text);
//                             // branchController.applyFilters(nameFilter: branchSearchController.text.trim());
//                             //branchController.applyFilters();
//                             Get.back();
//                           },
//                         ),
//                       ),
//                       SizedBox(width: Dimensions.px12.w),
//                       Expanded(
//                         child: OutlinedButton.icon(
//                           style: OutlinedButton.styleFrom(
//                             padding:  EdgeInsets.symmetric(vertical: Dimensions.px14.h),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(Dimensions.px8.r),
//                             ),
//                           ),
//                           icon: const Icon(Icons.refresh),
//                           label: const Text("Reset"),
//                           onPressed: () async {
//                           branchController.clearFilters();
//                           await SharedPreference.setString("branchName", '');
//                             Get.back();
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     ),
//     isScrollControlled: true,
//   );
// }
//
// /// Helper for date formatting
//

//
// import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
//
// class BranchFilterBottomSheet extends StatelessWidget {
//   BranchFilterBottomSheet({super.key});
//   final controller = Get.find<BranchController>();
//   bool barrierDismissible = true;
//
//   bool get isCreatedDateRangeValid {
//     final from = controller.createdFrom.value;
//     final to = controller.createdTo.value;
//
//     return (from.isEmpty && to.isEmpty) || (from.isNotEmpty && to.isNotEmpty);
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     barrierDismissible = false;
//     return Padding(
//       padding: EdgeInsets.only(
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//         left: 16.w,
//         right: 16.w,
//         top: 16.h,
//       ),
//       child: Column(
//
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: _dateButton(
//                   label: 'Created From',
//                   icon: Icons.date_range,
//                   dateValue: controller.createdFrom,
//                   context: context,
//                 ),
//               ),
//               Expanded(
//                 child: _dateButton(
//                   label: 'Created To',
//                   icon: Icons.date_range,
//                   dateValue: controller.createdTo,
//                   context: context,
//                 ),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Expanded(
//                 child: _dateButton(
//                   label: 'Select Date',
//                   icon: Icons.date_range,
//                   dateValue: controller.selectedDate,
//                   context: context,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 8.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.filter_alt),
//                 label: const Text("Apply Filters"),
//                   onPressed: () {
//
//                     if (!isCreatedDateRangeValid) {
//                       showErrorSnackBar(message: "Please select both 'Created From' and 'Created To' dates.");
//                       return;
//                     }
//
//                     final createdFrom = controller.createdFrom.value;
//                     final createdTo = controller.createdTo.value;
//
//                     if (createdFrom.isEmpty && createdTo.isEmpty && controller.selectedDate.value.isEmpty) {
//                       showErrorSnackBar(message: "Please select at least one filter before applying.");
//                       return;
//                     }
//
//                     if (createdFrom.isNotEmpty && createdTo.isNotEmpty) {
//                       final fromDate = DateTime.parse(createdFrom);
//                       final toDate = DateTime.parse(createdTo);
//
//                       if (fromDate.isAfter(toDate)) {
//                         showErrorSnackBar(message: "Created From date cannot be after Created To date.");
//                         return;
//                       }
//
//                       // ✅ If same date, expand to end of day
//                       if (fromDate.year == toDate.year &&
//                           fromDate.month == toDate.month &&
//                           fromDate.day == toDate.day) {
//                         controller.createdTo.value = toDate
//                             .add(const Duration(hours: 23, minutes: 59, seconds: 59))
//                             .toIso8601String();
//                       }
//                     }
//
//                     controller.getAllBranches(search: controller.branchNameFilter.value.trim());
//                     Get.back();
//                   }
//
//                 // onPressed: () {
//                 //   final createdFrom = controller.createdFrom.value;
//                 //   final createdTo = controller.createdTo.value;
//                 //
//                 //   // ✅ Check if all filters are empty
//                 //   if (createdFrom.isEmpty &&
//                 //       createdTo.isEmpty &&
//                 //       controller.selectedDate.value.isEmpty) {
//                 //     showErrorSnackBar(message: "Please select at least one filter before applying.");
//                 //     return;
//                 //   }
//                 //
//                 //   // ✅ Check if createdFrom == createdTo (same day)
//                 //   if (createdFrom.isNotEmpty && createdTo.isNotEmpty) {
//                 //     final fromDate = DateTime.parse(createdFrom);
//                 //     final toDate = DateTime.parse(createdTo);
//                 //
//                 //     if (fromDate.isAfter(toDate)) {
//                 //       showErrorSnackBar(message: "Created From date cannot be after Created To date.");
//                 //       return;
//                 //     }
//                 //
//                 //     // if (fromDate.year == toDate.year &&
//                 //     //     fromDate.month == toDate.month &&
//                 //     //     fromDate.day == toDate.day) {
//                 //     //   showErrorSnackBar(message: "Created From and Created To dates should not be the same.");
//                 //     //   return;
//                 //     // }
//                 //   }
//                 //
//                 //   controller.getAllBranches(
//                 //     search: controller.branchNameFilter.value.trim(),
//                 //   );
//                 //   Get.back();
//                 // },
//
//               ),
//               TextButton(
//                 child: const Text("Reset"),
//                 onPressed: () {
//                   if (controller.createdFrom.value.isEmpty &&
//                       controller.createdTo.value.isEmpty &&
//                       controller.selectedDate.value.isEmpty) {
//                     showErrorSnackBar(message: "Nothing to Reset !!");
//                   } else {
//                     controller.createdFrom.value = '';
//                     controller.createdTo.value = '';
//                     controller.selectedDate.value = '';
//                     controller.getAllBranches();
//                     Get.back();
//                   }
//                 },
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
//
//   // Widget _dateButton({
//   //   required String label,
//   //   required IconData icon,
//   //   required RxString dateValue,
//   //   required BuildContext context,
//   // }) {
//   //   return Obx(() => TextButton.icon(
//   //     icon: Icon(icon),
//   //     label: Text(
//   //       dateValue.value.isEmpty
//   //           ? label
//   //           : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
//   //     ),
//   //     onPressed: () async {
//   //       final date = await showDatePicker(
//   //         context: context,
//   //         initialDate: DateTime.now(),
//   //         firstDate: DateTime(2000),
//   //         lastDate: DateTime.now(),
//   //       );
//   //       if (date != null) {
//   //         dateValue.value = date.toIso8601String();
//   //       }
//   //     },
//   //   ));
//   // }
//
//   Widget _dateButton({
//     required String label,
//     required IconData icon,
//     required RxString dateValue,
//     required BuildContext context,
//   }) {
//     return Obx(() {
//       DateTime now = DateTime.now();
//       DateTime initialDate = now;
//       DateTime firstDate = DateTime(2000);
//       DateTime lastDate = now;
//
//       if (label == 'Created From') {
//         if (controller.createdTo.value.isNotEmpty) {
//           lastDate = DateTime.parse(controller.createdTo.value);
//
//           // ⚠️ Set initialDate within allowed range
//           if (initialDate.isAfter(lastDate)) {
//             initialDate = lastDate;
//           }
//         }
//       } else if (label == 'Created To') {
//         if (controller.createdFrom.value.isNotEmpty) {
//           firstDate = DateTime.parse(controller.createdFrom.value);
//
//           // ⚠️ Set initialDate within allowed range
//           if (initialDate.isBefore(firstDate)) {
//             initialDate = firstDate;
//           }
//         }
//       }
//
//       return TextButton.icon(
//         icon: Icon(icon),
//         label: Text(
//           dateValue.value.isEmpty
//               ? label
//               : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
//         ),
//         onPressed: () async {
//           final pickedDate = await showDatePicker(
//             context: context,
//             initialDate: initialDate,
//             firstDate: firstDate,
//             lastDate: lastDate,
//           );
//
//           if (pickedDate != null) {
//             dateValue.value = pickedDate.toIso8601String();
//           }
//         },
//       );
//     });
//   }
//
// }
//


import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BranchFilterBottomSheet extends StatelessWidget {
  BranchFilterBottomSheet({super.key});
  final controller = Get.find<BranchController>();

  bool get isCreatedDateRangeValid {
    final from = controller.createdFrom.value;
    final to = controller.createdTo.value;
    return (from.isEmpty && to.isEmpty) || (from.isNotEmpty && to.isNotEmpty);
  }

  void resetCreatedAndSelectedDates() {
    controller.createdFrom.value = '';
    controller.createdTo.value = '';
    controller.selectedDate.value = '';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16.w,
        right: 16.w,
        top: 16.h,
      ),
      child: Obx(() => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Left: Created From + Select Date | Right: Created To + Reset
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    _dateButton(
                      label: 'Created From',
                      icon: Icons.date_range,
                      dateValue: controller.createdFrom,
                      isDisabled: controller.selectedDate.value.isNotEmpty,
                      context: context,
                    ),
                    SizedBox(height: 10.h),
                    _dateButton(
                      label: 'Select Date',
                      icon: Icons.date_range,
                      dateValue: controller.selectedDate,
                      isDisabled: controller.createdFrom.value.isNotEmpty || controller.createdTo.value.isNotEmpty,
                      context: context,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 55.w),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    _dateButton(
                      label: 'Created To',
                      icon: Icons.date_range,
                      dateValue: controller.createdTo,
                      isDisabled: controller.selectedDate.value.isNotEmpty,
                      context: context,
                    ),
                    SizedBox(height: 10.h),
                    TextButton.icon(
                      icon: const Icon(Icons.refresh, color: Colors.blue),
                      label: const Text("Reset", style: TextStyle(color: Colors.blue)),
                      // icon: const Icon(Icons.refresh),
                      // label: const Text("Reset"),
                      onPressed: () {
                        if (controller.createdFrom.value.isEmpty &&
                            controller.createdTo.value.isEmpty &&
                            controller.selectedDate.value.isEmpty) {
                          Helper.showSnackBar(title: "Note" ,message: "Nothing to reset!");
                        } else {
                          resetCreatedAndSelectedDates();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          // Apply & Clear Filters Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                icon: const Icon(Icons.filter_alt, color: Colors.white),
                label: const Text("Apply Filters", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  if (!isCreatedDateRangeValid) {
                    Helper.showSnackBar(title: "Note" ,message: "Please select both 'Created From' and 'Created To' dates.");
                    return;
                  }

                  final from = controller.createdFrom.value;
                  final to = controller.createdTo.value;

                  if (from.isEmpty && to.isEmpty && controller.selectedDate.value.isEmpty) {
                    Helper.showSnackBar(title: "Note" ,message: "Please select at least one filter.");
                    return;
                  }

                  if (from.isNotEmpty && to.isNotEmpty) {
                    final fromDate = DateTime.parse(from);
                    final toDate = DateTime.parse(to);

                    if (fromDate.isAfter(toDate)) {
                      Helper.showSnackBar(title: "Note" ,message: "Created From date cannot be after Created To date.");
                      return;
                    }

                    // If same date, optionally expand "To" to end of day
                    if (fromDate.year == toDate.year &&
                        fromDate.month == toDate.month &&
                        fromDate.day == toDate.day) {
                      controller.createdTo.value = toDate
                          .add(const Duration(hours: 23, minutes: 59, seconds: 59))
                          .toIso8601String();
                    }
                  }

                  controller.getAllBranches(search: controller.branchNameFilter.value.trim());
                  Get.back();
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                icon: const Icon(Icons.delete),
                label: const Text("Clear Filters"),
                onPressed: () {
                  controller.createdFrom.value = '';
                  controller.createdTo.value = '';
                  controller.selectedDate.value = '';
                  controller.getAllBranches();
                  Get.back();
                },
              ),
            ],
          ),
        ],
      )),
    );
  }

  Widget _dateButton({
    required String label,
    required IconData icon,
    required RxString dateValue,
    required BuildContext context,
    bool isDisabled = false,
  }) {
    return Obx(() {
      DateTime now = DateTime.now();
      DateTime initialDate = now;
      DateTime firstDate = DateTime(2000);
      DateTime lastDate = now;

      if (label == 'Created From' && controller.createdTo.value.isNotEmpty) {
        lastDate = DateTime.parse(controller.createdTo.value);
        if (initialDate.isAfter(lastDate)) initialDate = lastDate;
      } else if (label == 'Created To' && controller.createdFrom.value.isNotEmpty) {
        firstDate = DateTime.parse(controller.createdFrom.value);
        if (initialDate.isBefore(firstDate)) initialDate = firstDate;
      }

      return TextButton.icon(
        icon: Icon(icon, color: isDisabled ? Colors.grey : Colors.blue),
        label: Text(
          dateValue.value.isEmpty
              ? label
              : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
          style: TextStyle(color: isDisabled ? Colors.grey : Colors.blue),
        ),
        // icon: Icon(icon, color: isDisabled ? Colors.grey : null),
        // label: Text(
        //   dateValue.value.isEmpty
        //       ? label
        //       : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
        //   style: TextStyle(color: isDisabled ? Colors.grey : null),
        // ),
        onPressed: isDisabled
            ? null
            : () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: initialDate,
            firstDate: firstDate,
            lastDate: lastDate,
          );
          if (picked != null) {
            dateValue.value = picked.toIso8601String();
          }
        },
      );
    });
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
//
// class OrganizationFilterBottomSheet extends StatelessWidget {
//   final OrganizationController controller = Get.find();
//
//   OrganizationFilterBottomSheet({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(16.0.r),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text('Filter Organizations',
//               style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 10),
//
//           // Created Date Filters
//           Row(
//             children: [
//               Expanded(child: _dateFilter(context, 'Created From', controller.createdFrom)),
//               const SizedBox(width: 8),
//               Expanded(child: _dateFilter(context, 'Created To', controller.createdTo)),
//             ],
//           ),
//
//           const SizedBox(height: 10),
//
//           // Updated Date Filters
//           Row(
//             children: [
//               Expanded(child: _dateFilter(context, 'Updated From', controller.updatedFrom)),
//               const SizedBox(width: 8),
//               Expanded(child: _dateFilter(context, 'Updated To', controller.updatedTo)),
//             ],
//           ),
//
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               ElevatedButton.icon(
//                 onPressed: () {
//                   controller.getAllOrganizations(
//                     search: controller.organizationSearchController.text.trim(),
//                   );
//                   Get.back();
//                 },
//                 icon: const Icon(Icons.filter_alt),
//                 label: const Text("Apply Filters"),
//               ),
//               TextButton(
//                 onPressed: () {
//                   controller.createdFrom.value = '';
//                   controller.createdTo.value = '';
//                   controller.updatedFrom.value = '';
//                   controller.updatedTo.value = '';
//                   controller.getAllOrganizations();
//                   Get.back();
//                 },
//                 child: const Text("Reset"),
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _dateFilter(BuildContext context, String label, RxString dateValue) {
//     return Obx(() => TextButton.icon(
//       icon: const Icon(Icons.date_range),
//       label: Text(
//         dateValue.value.isEmpty
//             ? label
//             : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
//       ),
//       onPressed: () async {
//         final date = await showDatePicker(
//           context: context,
//           initialDate: DateTime.now(),
//           firstDate: DateTime(2000),
//           lastDate: DateTime.now(),
//         );
//         if (date != null) {
//           dateValue.value = date.toIso8601String();
//         }
//       },
//     ));
//   }
// }
// import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import '../../../view_model/organization_controller/organization_controller.dart';
//
// class OrganizationFilterBottomSheet extends StatelessWidget {
//   OrganizationFilterBottomSheet({super.key});
//
//   bool get isCreatedDateRangeValid {
//     final from = controller.createdFrom.value;
//     final to = controller.createdTo.value;
//
//     return (from.isEmpty && to.isEmpty) || (from.isNotEmpty && to.isNotEmpty);
//   }
//
//
//   final controller = Get.find<OrganizationController>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         bottom: MediaQuery
//             .of(context)
//             .viewInsets
//             .bottom,
//         left: 16.w,
//         right: 16.w,
//         top: 16.h,
//       ),
//       child: Column(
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
//
//             children: [
//               Expanded(
//                 child: _dateButton(
//                   label: 'Select Date',
//                   icon: Icons.date_range,
//                   dateValue: controller.selectedDate,
//                   context: context,
//                 ),
//               ),
//               // Expanded(
//               //   child: _dateButton(
//               //     label: 'Updated From',
//               //     icon: Icons.update,
//               //     dateValue: controller.updatedFrom,
//               //     context: context,
//               //   ),
//               // ),
//               // Expanded(
//               //   child: _dateButton(
//               //     label: 'Updated To',
//               //     icon: Icons.update,
//               //     dateValue: controller.updatedTo,
//               //     context: context,
//               //   ),
//               // ),
//             ],
//           ),
//           SizedBox(height: 8.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.filter_alt),
//                 label: const Text("Apply Filters"),
//                 onPressed: () {
//
//                   if (!isCreatedDateRangeValid) {
//                     showErrorSnackBar(message: "Please select both 'Created From' and 'Created To' dates.");
//                     return;
//                   }
//
//                   final createdFrom = controller.createdFrom.value;
//                   final createdTo = controller.createdTo.value;
//
//                   // ✅ Check if all filters are empty
//                   if (createdFrom.isEmpty &&
//                       createdTo.isEmpty &&
//                       controller.selectedDate.value.isEmpty) {
//                     showErrorSnackBar(
//                         message: "Please select at least one filter before applying.");
//                     return;
//                   }
//
//                   // ✅ Check if createdFrom == createdTo (same day)
//                   if (createdFrom.isNotEmpty && createdTo.isNotEmpty) {
//                     final fromDate = DateTime.parse(createdFrom);
//                     final toDate = DateTime.parse(createdTo);
//
//                     if (fromDate.isAfter(toDate)) {
//                       showErrorSnackBar(message: "Created From date cannot be after Created To date.");
//                       return;
//                     }
//
//                     // if (fromDate.year == toDate.year &&
//                     //     fromDate.month == toDate.month &&
//                     //     fromDate.day == toDate.day) {
//                     //   showErrorSnackBar(
//                     //       message: "Created From and Created To dates should not be the same.");
//                     //   return;
//                     // }
//                   }
//
//                   controller.getAllOrganizations(
//                     search: controller.organizationSearchController.text.trim(),
//                   );
//                   Get.back();
//                 },
//                 // onPressed: () {
//                 //   if (controller.createdFrom.value.isEmpty &&
//                 //       controller.createdTo.value.isEmpty &&
//                 //       // controller.updatedFrom.value.isEmpty &&
//                 //       // controller.updatedTo.value.isEmpty
//                 //       controller.selectedDate.value.isEmpty) {
//                 //     showErrorSnackBar(message: "Please select at least one filter before applying.");
//                 //   } else {
//                 //     controller.getAllOrganizations(
//                 //       search: controller.organizationSearchController.text.trim(),
//                 //     );
//                 //     Get.back();
//                 //   }
//                 // },
//               ),
//               TextButton(
//                 child: const Text("Reset"),
//                 onPressed: () {
//                   if (controller.createdFrom.value.isEmpty &&
//                       controller.createdTo.value.isEmpty &&
//                       controller.selectedDate.value.isEmpty
//                   // controller.updatedFrom.value.isEmpty &&
//                   // controller.updatedTo.value.isEmpty
//                   ) {
//                     showErrorSnackBar(message: "Nothing to Reset !!");
//                   } else {
//                     controller.createdFrom.value = '';
//                     controller.createdTo.value = '';
//                     controller.selectedDate.value = '';
//                     // controller.updatedFrom.value = '';
//                     // controller.updatedTo.value = '';
//                     controller.getAllOrganizations();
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
// //   Widget _dateButton({
// //     required String label,
// //     required IconData icon,
// //     required RxString dateValue,
// //     required BuildContext context,
// //   }) {
// //     return Obx(() => TextButton.icon(
// //       icon: Icon(icon),
// //       label: Text(
// //         dateValue.value.isEmpty
// //             ? label
// //             : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
// //       ),
// //       onPressed: () async {
// //         final date = await showDatePicker(
// //           context: context,
// //           initialDate: DateTime.now(),
// //           firstDate: DateTime(2000),
// //           lastDate: DateTime.now(),
// //         );
// //         if (date != null) {
// //           dateValue.value = date.toIso8601String();
// //         }
// //       },
// //     ));
// //   }
// // }
// //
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
//
// //   Widget _dateButton({
// //     required String label,
// //     required IconData icon,
// //     required RxString dateValue,
// //     required BuildContext context,
// //   }) {
// //     return Obx(() =>
// //         TextButton.icon(
// //           icon: Icon(icon),
// //           label: Text(
// //             dateValue.value.isEmpty
// //                 ? label
// //                 : DateFormat('yyyy-MM-dd').format(
// //                 DateTime.parse(dateValue.value)),
// //           ),
// //           onPressed: () async {
// //             DateTime initialDate = DateTime.now();
// //             DateTime firstDate = DateTime(2000);
// //             DateTime lastDate = DateTime.now();
// //
// //             // Handle constraints for Created From and Created To
// //             if (label == 'Created From' &&
// //                 controller.createdTo.value.isNotEmpty) {
// //               lastDate = DateTime.parse(controller.createdTo
// //                   .value); // Prevent selecting after createdTo
// //             } else if (label == 'Created To' &&
// //                 controller.createdFrom.value.isNotEmpty) {
// //               firstDate = DateTime.parse(controller.createdFrom
// //                   .value); // Prevent selecting before createdFrom
// //             }
// //
// //             final pickedDate = await showDatePicker(
// //               context: context,
// //               initialDate: initialDate,
// //               firstDate: firstDate,
// //               lastDate: lastDate,
// //             );
// //
// //             if (pickedDate != null) {
// //               dateValue.value = pickedDate.toIso8601String();
// //             }
// //           },
// //         ));
// //   }
// }

import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../view_model/organization_controller/organization_controller.dart';


class OrganizationFilterBottomSheet extends StatelessWidget {
  OrganizationFilterBottomSheet({super.key});

  final controller = Get.find<OrganizationController>();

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
          // Left column (Created From + Select Date) and Right column (Created To + Reset)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Column 1: Created From + Select Date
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
              // Column 2: Created To + Reset Button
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
                      // icon: Icon(Icons.refresh),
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

          // Apply and Clear buttons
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
                // icon: const Icon(Icons.filter_alt),
                // label: const Text("Apply Filters"),
                onPressed: () {
                  if (!isCreatedDateRangeValid) {
                    Helper.showSnackBar(title: "Note" ,message: "Please select both 'Created From' and 'Created To' dates.");
                    return;
                  }

                  if (controller.createdFrom.value.isEmpty &&
                      controller.createdTo.value.isEmpty &&
                      controller.selectedDate.value.isEmpty) {
                    Helper.showSnackBar(title: "Note" ,message: "Please select at least one filter.");
                    return;
                  }

                  if (controller.createdFrom.value.isNotEmpty &&
                      controller.createdTo.value.isNotEmpty) {
                    final from = DateTime.parse(controller.createdFrom.value);
                    final to = DateTime.parse(controller.createdTo.value);
                    if (from.isAfter(to)) {
                      Helper.showSnackBar(title: "Note" ,message: "Created From date cannot be after Created To date.");
                      return;
                    }
                  }

                  controller.getAllOrganizations(
                    search: controller.organizationSearchController.text.trim(),
                  );
                  Get.back();
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                icon: const Icon(Icons.delete, color: Colors.white),
                label: const Text("Clear Filters", style: TextStyle(color: Colors.white)),
                // icon: const Icon(Icons.delete),
                // label: const Text("Clear Filters"),
                onPressed: () {
                  controller.createdFrom.value = '';
                  controller.createdTo.value = '';
                  controller.selectedDate.value = '';
                  controller.getAllOrganizations();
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


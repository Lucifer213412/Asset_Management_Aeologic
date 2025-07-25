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
                          showNoteSnackBar(message: "Nothing to reset");
                          //Helper.showSnackBar(title: "Note" ,message: "Nothing to reset!");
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
                    showNoteSnackBar(message: "Please select both 'Created From' and 'Created To' dates.");
                    //Helper.showSnackBar(title: "Note" ,message: "Please select both 'Created From' and 'Created To' dates.");
                    return;
                  }

                  if (controller.createdFrom.value.isEmpty &&
                      controller.createdTo.value.isEmpty &&
                      controller.selectedDate.value.isEmpty) {
                    showNoteSnackBar(message: "Please select at least one filter.");
                   // Helper.showSnackBar(title: "Note" ,message: "Please select at least one filter.");
                    return;
                  }

                  if (controller.createdFrom.value.isNotEmpty &&
                      controller.createdTo.value.isNotEmpty) {
                    final from = DateTime.parse(controller.createdFrom.value);
                    final to = DateTime.parse(controller.createdTo.value);
                    if (from.isAfter(to)) {
                      showNoteSnackBar(message: "Created From date cannot be after Created To date.");
                      //Helper.showSnackBar(title: "Note" ,message: "Created From date cannot be after Created To date.");
                      return;
                    }
                    if (from.year == to.year &&
                        from.month == to.month &&
                        from.day == to.day) {
                      controller.createdTo.value = to
                          .add(const Duration(hours: 23, minutes: 59, seconds: 59))
                          .toIso8601String();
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


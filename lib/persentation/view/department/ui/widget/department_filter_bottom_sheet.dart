import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DepartmentFilterBottomSheet extends StatelessWidget {
  DepartmentFilterBottomSheet({super.key});
  final controller = Get.find<DepartmentController>();

  bool get isCreatedDateRangeValid {
    final from = controller.createdFrom.value;
    final to = controller.createdTo.value;
    return (from.isEmpty && to.isEmpty) || (from.isNotEmpty && to.isNotEmpty);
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: _dateButton(
                  label: 'Created From',
                  icon: Icons.date_range,
                  dateValue: controller.createdFrom,
                  context: context,
                ),
              ),
              Expanded(
                child: _dateButton(
                  label: 'Created To',
                  icon: Icons.date_range,
                  dateValue: controller.createdTo,
                  context: context,
                ),
              ),
            ],
          ),
          // Row(
          //   children: [
          //     Expanded(
          //       child: _dateButton(
          //         label: 'Select Date',
          //         icon: Icons.date_range,
          //         dateValue: controller.selectedDate,
          //         context: context,
          //       ),
          //     ),
          //   ],
          // ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.filter_alt),
                label: const Text("Apply Filters"),
                onPressed: () {
                  if (!isCreatedDateRangeValid) {
                    showErrorSnackBar(message: "Please select both 'Created From' and 'Created To' dates.");
                    return;
                  }

                  if (controller.createdFrom.value.isNotEmpty && controller.createdTo.value.isNotEmpty) {
                    final from = DateTime.parse(controller.createdFrom.value);
                    final to = DateTime.parse(controller.createdTo.value);

                    if (from.isAfter(to)) {
                      showErrorSnackBar(message: "Created From date cannot be after Created To date.");
                      return;
                    }

                    if (from.year == to.year && from.month == to.month && from.day == to.day) {
                      controller.createdTo.value = to
                          .add(const Duration(hours: 23, minutes: 59, seconds: 59))
                          .toIso8601String();
                    }
                  }

                  controller.fetchDepartment(search: controller.departmentSearchController.text.trim());
                  Get.back();
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.delete),
                label: const Text("Clear Filters"),
                onPressed: () {
                  if (controller.createdFrom.value.isEmpty &&
                      controller.createdTo.value.isEmpty
                      //&& controller.selectedDate.value.isEmpty
                  ) {
                    showErrorSnackBar(message: "Nothing to Reset !!");
                  } else {
                    controller.createdFrom.value = '';
                    controller.createdTo.value = '';
                    //controller.selectedDate.value = '';
                    controller.fetchDepartment();
                    Get.back();
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dateButton({
    required String label,
    required IconData icon,
    required RxString dateValue,
    required BuildContext context,
  }) {
    return Obx(() {
      DateTime now = DateTime.now();
      DateTime initialDate = now;
      DateTime firstDate = DateTime(2000);
      DateTime lastDate = now;

      if (label == 'Created From') {
        if (controller.createdTo.value.isNotEmpty) {
          lastDate = DateTime.parse(controller.createdTo.value);
          if (initialDate.isAfter(lastDate)) initialDate = lastDate;
        }
      } else if (label == 'Created To') {
        if (controller.createdFrom.value.isNotEmpty) {
          firstDate = DateTime.parse(controller.createdFrom.value);
          if (initialDate.isBefore(firstDate)) initialDate = firstDate;
        }
      }

      return TextButton.icon(
        icon: Icon(icon),
        label: Text(
          dateValue.value.isEmpty
              ? label
              : DateFormat('yyyy-MM-dd').format(DateTime.parse(dateValue.value)),
        ),
        onPressed: () async {
          final pickedDate = await showDatePicker(
            context: context,
            initialDate: initialDate,
            firstDate: firstDate,
            lastDate: lastDate,
          );

          if (pickedDate != null) {
            dateValue.value = pickedDate.toIso8601String();
          }
        },
      );
    });
  }
}

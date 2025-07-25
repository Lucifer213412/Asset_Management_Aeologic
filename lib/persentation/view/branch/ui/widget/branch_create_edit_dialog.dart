import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/branch/getBranch/branch_model.dart';
import 'package:assest_managment/domain/model/branch/update_branch/update_branch_request_model.dart';
import 'package:assest_managment/persentation/view/organization/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:country_state_city_picker/country_state_city_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Future<void> showCreateBranchDialog({bool isEdit = false, Branch? branch}) async {
  final branchController = Get.put(BranchController());
  final orgController = Get.put(OrganizationController());

  final nameCtrl = TextEditingController(text: branch?.branchName ?? '');
  final selectedOrg = RxnString(branch?.company?.id ?? '');
  final formKey = GlobalKey<FormState>();
  String selectedState = branch?.state ?? '';
  String selectedCity = branch?.city ?? '';

  final RxString nameError = ''.obs;

  final userRole = await SharedPreference.getUserRole(); // "ADMIN" or "SUPERADMIN"
  final userOrgId = await SharedPreference.getUserOrganizationId(); // user's organization ID

  // If not editing, prepare organization data
  if (!isEdit) {
    if (userRole == "ADMIN") {
      selectedOrg.value = userOrgId ?? '';
    } else {
      await orgController.getAllOrganizations();
    }
  }

  Get.dialog(
    StatefulBuilder(
      builder: (context, setState) {
        return AlertDialog(
            actionsAlignment: MainAxisAlignment.spaceBetween,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(isEdit ? AppString.editBranch : AppString.addBranch),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              //padding: const EdgeInsets.only(bottom: 5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(AppString.branch),
                  if (!isEdit && userRole == "SUPERADMIN")
                    Obx(() => DropdownButtonFormField<String>(
                      isExpanded: true,
                      value: selectedOrg.value!.isEmpty ? null : selectedOrg.value,
                      items: orgController.organizationList
                          .map((org) => DropdownMenuItem<String>(
                        value: org.id,
                        child: Text(org.organizationName ?? ''),
                      ))
                          .toList(),
                      onChanged: (val) {
                        FocusScope.of(context).unfocus();
                        selectedOrg.value = val ?? '';
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        labelText: AppString.selectOrganization,
                        fillColor: Colors.blue.shade50,
                        filled: true,
                        border: const OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Colors.blue, width: 2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? AppString.pleaseSelectOrganization
                          : null,
                    )),
                   SizedBox(height: 10.h),
                  Obx(() => CustomTextField(
                    maxLength: 25,
                    label: AppString.nameBranch,
                    controller: nameCtrl,
                    errorText: nameError.value.isEmpty ? null : nameError.value,
                    validator: (val) => Validators.validateInput(val, AppString.nameBranch, 3),
                    onChanged: (val) {
                      nameError.value = Validators.validateInput(val, AppString.nameBranch, 3) ?? '';
                    },
                  )),

                  // CustomTextField(
                  //   label: AppString.nameBranch,
                  //   controller: nameCtrl,
                  //   validator: (val) => Validators.validateInput(val, AppString.nameBranch, 3),
                  // ),
                   SizedBox(height: 10.h),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: SelectState(
                      onCountryChanged: (country) {},
                      onStateChanged: (state) => selectedState = state,
                      onCityChanged: (city) => selectedCity = city,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
              ),
              onPressed: Get.back,
              child: const Text(AppString.cancel, style: TextStyle(color: Colors.white),),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
              ),
              child: Text(isEdit ? AppString.update : AppString.save, style: const TextStyle(color: Colors.white),),
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  if (formKey.currentState?.validate() ?? false) {
                    final name = nameCtrl.text.trim();

                    if (selectedState.isEmpty || selectedCity.isEmpty) {
                      Get.rawSnackbar(
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.blue.shade50,
                        margin: const EdgeInsets.all(12),
                        borderRadius: 10,
                        padding: const EdgeInsets.all(16),
                        messageText: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Note:",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Please select both state and city.",
                              style: TextStyle(color: Colors.black),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    if (isEdit) {
                      // ✅ Check for unchanged data
                      if (branch!.branchName?.trim() == name &&
                          branch.state?.trim() == selectedState.trim() &&
                          branch.city?.trim() == selectedCity.trim()) {
                        Get.rawSnackbar(
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.blue.shade50,
                          margin: const EdgeInsets.all(12),
                          borderRadius: 10,
                          padding: const EdgeInsets.all(16),
                          messageText: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Note:",
                                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "No changes made to branch.",
                                style: TextStyle(color: Colors.black),
                              ),
                            ],
                          ),
                        );
                        return;
                      }

                      final request = UpdateBranchRequest(
                        branchName: name,
                        state: selectedState,
                        city: selectedCity,
                      );
                      branchController.updateBranch(branch.id ?? '', request);
                    } else {
                      branchController.addBranch(
                        name,
                        selectedState,
                        selectedCity,
                        selectedOrg.value.toString(),
                      );
                    }

                    Get.back();
                  }
                }
            )
          ],
        );
      },
    ),
    barrierDismissible: false,
  );

}
Widget _buildSectionTitle(String title) {
  return Text(
    title,
    style: TextStyle(fontSize: Dimensions.px16.sp, fontWeight: FontWeight.bold, color: Colors.blueAccent),
  );
}

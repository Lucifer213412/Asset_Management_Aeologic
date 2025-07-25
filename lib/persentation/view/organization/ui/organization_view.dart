import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/domain/model/organization/create_organization/create_organization_response_model.dart';
import 'package:assest_managment/domain/model/organization/organization_by_id_model.dart';
import 'package:assest_managment/domain/model/organization/standardRequestModelClass/standard_organizaton_request_model.dart';
import 'package:assest_managment/persentation/view/organization/widget/organization_bottom_sheet_filter.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';

class OrganizationView extends GetView<OrganizationController> {
  const OrganizationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: const Text(AppString.organization)),
      appBar: AppBar(
        title: const Text(AppString.organization),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.filter_alt),
        //     onPressed: () {
        //       showModalBottomSheet(
        //         context: context,
        //         shape: RoundedRectangleBorder(
        //           borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        //         ),
        //         isScrollControlled: true,
        //         builder: (context) => OrganizationFilterBottomSheet(),
        //       );
        //     },
        //   )
        // ],
      ),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: Helper.platformProgressWidget());
        }

        return Column(
          children: [
            // 🔍 Always-visible Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: controller.organizationSearchController,
                onSubmitted: (val) {
                  controller.getAllOrganizations(search: val.trim());
                },
                decoration: InputDecoration(
                  hintText: "Search Organization ...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon:
                  controller.organizationSearchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      controller.organizationSearchController.clear();
                      controller.getAllOrganizations();
                    },
                  )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                cursorColor: Colors.blue,
              ),
            ),

            // 📄 Organization List or Empty State
            Expanded(
              child: controller.organizationList.isEmpty
                  ? Center(
                child: Text(
                  AppString.noOrganization,
                  style: TextStyle(
                      fontSize: Dimensions.px16.sp, color: Colors.black54),
                ),
              )
                  : SlidableAutoCloseBehavior(
                child: ListView.builder(
                  physics: const ClampingScrollPhysics(),
                  controller: controller.scrollController,
                  padding: EdgeInsets.all(Dimensions.px12.r),
                  itemCount: controller.organizationList.length +
                      (controller.isPaginationLoading.value ? 1 : 0),
                  itemBuilder: (_, index) {
                    if (index == controller.organizationList.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator( color: Colors.blue,)),
                      );
                    }

                    final OrganizationResult org =
                    controller.organizationList[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: Dimensions.px6.w),
                      child: Slidable(
                        key: ValueKey(org.id ?? index),
                        endActionPane: ActionPane(
                          motion: const DrawerMotion(),
                          extentRatio: 0.45,
                          children: [
                            SlidableAction(
                              onPressed: (_) => showCreateOrganizationDialog(
                                  context: context, isEdit: true, org: org),
                              backgroundColor: Colors.blue.shade100,
                              foregroundColor: Colors.blue.shade800,
                              icon: Icons.edit,
                              borderRadius:
                              BorderRadius.circular(Dimensions.px12.r),
                            ),
                            SlidableAction(
                              onPressed: (_) {
                                DialogsBox.showDeleteSelectedDialog(
                                  context: context,
                                  name: org.organizationName ?? '',
                                  onConfirm: () {
                                    Get.back();
                                    controller
                                        .deleteOrganizationById(org.id ?? '');
                                  },
                                  onCancel: () {
                                    controller.selectedIds.clear();
                                    Get.back();
                                  },
                                  title: AppString.organization,
                                  subtitle: '',
                                );
                              },
                              backgroundColor: Colors.red.shade100,
                              foregroundColor: Colors.red.shade800,
                              icon: Icons.delete,
                              borderRadius:
                              BorderRadius.circular(Dimensions.px12.r),
                            ),
                          ],
                        ),
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(Dimensions.px10.r)),
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: Dimensions.px16.w,
                                vertical: Dimensions.px10.h),
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue.shade50,
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: Colors.blue.shade800,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              org.organizationName ?? '',
                              style: TextStyle(
                                fontSize: Dimensions.px16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
      floatingActionButton: Obx(() => controller.isLoading.value
          ? const SizedBox.shrink()
          : FloatingActionButton(
              onPressed: controller.isLoading.value
                  ? null
                  : () => showCreateOrganizationDialog(context: context),
              child: const Icon(Icons.add),
            )),
    );
  }

  void showCreateOrganizationDialog({
    required BuildContext context,
    bool isEdit = false,
    OrganizationResult? org,
  }) {
    final nameController = TextEditingController(text: org?.organizationName);
    final formKey = GlobalKey<FormState>();
    final RxString nameError = ''.obs; // ✅ Add observable for live validation

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.px12.r),
        ),
        title: Text(
          isEdit ? AppString.editOrganization : AppString.addOrganization,
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(AppString.nameOrganization),
              SizedBox(height: 8.h),
              Obx(() => TextFormField(
                maxLength: 25,
                controller: nameController,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (val) => Validators.validateInput(val, AppString.nameOrganization, 3),
                onChanged: (val) {
                  nameError.value =
                      Validators.validateInput(val, AppString.nameOrganization, 3) ?? '';
                },
                decoration: InputDecoration(
                  errorText: nameError.value.isEmpty ? null : nameError.value,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Dimensions.px8.r),
                  ),
                  filled: true,
                  fillColor: Colors.blue.shade50,
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: "Enter Organization Name",
                  counterText: '',
                ),
                cursorColor: Colors.blue,
              )),
            ],
          ),
        ),

        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, ),
            onPressed: Get.back,
            child: const Text(AppString.cancel, style: TextStyle(color: Colors.white),),
          ),
          //SizedBox(width: 50.w),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, ),
            child: Text(isEdit ? AppString.update : AppString.save, style: TextStyle(color: Colors.white),),
              onPressed: () {
                nameError.value = Validators
                    .validateInput(nameController.text.trim(), AppString.nameOrganization, 3) ?? '';

                if (formKey.currentState?.validate() ?? false) {
                  final name = nameController.text.trim();
                  final request = StandardOrganizationRequest(organizationName: name);

                  if (isEdit) {
                    if (name == org!.organizationName.trim()) {
                      Get.back();
                      showNoteSnackBar(message: "No changes made to the Organization");
                      //Helper.showSnackBar(title: "Note", message: "No changes made to the Organization");
                    } else {
                      controller.updateOrganization(org.id ?? '', request);
                      Get.back();
                    }
                  } else {
                    controller.addOrganization(name);
                    Get.back();
                  }
                }
              }

          )
        ],
      ),
    );
  }
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: Dimensions.px16.sp, fontWeight: FontWeight.bold, color: Colors.blueAccent),
    );
  }
}
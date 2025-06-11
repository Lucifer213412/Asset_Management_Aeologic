import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import 'create_user_view.dart';

class UserInfoView extends GetView<UserController> {
   const UserInfoView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppString.userInfo)),
      drawer: const AppDrawer(),
      body:  Obx((){
        if (controller.isLoading.value) {
          return Center(child:  Helper.platformProgressWidget());
        }

        if (controller.userList.isEmpty) {
          return  const Center(child: Text(AppString.noUsers));
        }
          return SlidableAutoCloseBehavior(
            child: ListView.separated(
                padding:  EdgeInsets.all(Dimensions.px12.r),
                separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
                itemCount: controller.userList.length,
                itemBuilder: (context, index) {
                  final user = controller.userList[index];
              //    final dummyUser = controller.dummyUserList[index];
                  return Slidable(
                    key: ValueKey(user.id),
                    endActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      children: [
                        SlidableAction(
                          onPressed: (_) => Get.to(() => CreateUserPage(user: user, isEdit: true)),
                          backgroundColor: Colors.blue.shade100,
                          foregroundColor: Colors.blue.shade800,
                          icon: Icons.edit,
                          borderRadius: BorderRadius.circular(Dimensions.px12.r),
                        ),

                        SlidableAction(
                          onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
                            context: context,
                            name: user.userName,
                            title: AppString.user,
                            subtitle: '',
                            // onConfirm: () => controller.deleteUser(user.id),
                            // onCancel: () {},
                            onConfirm: () async {
                              Navigator.of(context).pop(); // Close the dialog first
                              await controller.deleteUser(user.id); // Then perform deletion
                            },
                            onCancel: () {
                              Navigator.of(context).pop(); // Just close the dialog
                            },
                          ),
                          backgroundColor: Colors.red,
                          icon: Icons.delete,
                        ),
                      ],
                    ),
                    child: Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                        title: Text(user.userName, style: Theme.of(context).textTheme.titleMedium),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             SizedBox(height: Dimensions.px4.h),
                            Text(user.company?.organizationName ?? '', style: Theme.of(context).textTheme.bodySmall),
                            Text(user.userRole, style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ),
                  );}),
          );
                }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() =>  const CreateUserPage(isEdit: false,)),
        child: const Icon(Icons.add),
      ),
    );
  }
}

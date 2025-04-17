import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'create_user_view.dart';

class UserInfoView extends StatelessWidget {
   UserInfoView({super.key});
  final controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppString.userInfo)),
      drawer: const AppDrawer(),
      body:  Obx((){
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.userList.isEmpty) {
          return  const Center(child: Text(AppString.noOrganization));
        }
          return ListView.builder(
        itemCount: controller.userList.length,
        itemBuilder: (context, index) {
          final user = controller.userList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              title: Text(user.userName),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.email),
                  Text(user.phone),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => Get.to(() => CreateUserPage(user: user)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => DialogsBox.showDeleteSelectedDialog(context: context,name: user.userName, onConfirm: () { controller.deleteUser(user.id); }, onCancel: () {
                    //  controller.selectedIds.clear();
                    }, title: AppString.user, subtitle: ''),
                  ),
                ],
              ),
            ),
          );
        },
      );}),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() =>  CreateUserPage()),
        child: const Icon(Icons.add),
      ),
    );
  }
}

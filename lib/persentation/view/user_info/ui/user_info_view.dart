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
      appBar: AppBar(title: const Text('UserInfo')),
      drawer: const AppDrawer(),
      body:  Obx(() => controller.userList.isEmpty
          ? const Center(child: Text("No users available"))
          : ListView.builder(
        itemCount: controller.userList.length,
        itemBuilder: (context, index) {
          final user = controller.userList[index];
          return ListTile(
            title: Text(user.userName),
            subtitle: Text(user.email),
            trailing: Text(user.phone),
          );
        },
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() =>  CreateUserPage()),
        child: const Icon(Icons.add),
      ),
    );
  }
}

import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'create_user_view.dart';

class UserInfoView extends StatefulWidget {
   const UserInfoView({super.key});

  @override
  State<UserInfoView> createState() => _UserInfoViewState();
}

class _UserInfoViewState extends State<UserInfoView> {
  late final UserController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(UserController(), permanent: true); // << ensure permanent
  }

  @override
  void dispose() {
    // If you don't use permanent: true, and want to dispose:
    // Get.delete<UserController>();
    super.dispose();
  }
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
          return SlidableAutoCloseBehavior(
            child: ListView.separated(
                padding: const EdgeInsets.all(12),
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: controller.userList.length,
                itemBuilder: (context, index) {
                  final user = controller.userList[index];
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
                          borderRadius: BorderRadius.circular(12),
                        ),

                        SlidableAction(
                          onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
                            context: context,
                            name: user.userName,
                            title: AppString.user,
                            subtitle: '',
                            onConfirm: () => controller.deleteUser(user.id),
                            onCancel: () {},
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
                            const SizedBox(height: 4),
                            Text(user.email, style: Theme.of(context).textTheme.bodySmall),
                            Text(user.phone, style: Theme.of(context).textTheme.bodySmall),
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

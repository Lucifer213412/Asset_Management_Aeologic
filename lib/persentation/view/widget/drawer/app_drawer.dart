import 'package:assest_managment/persentation/view_model/drawer_controller/drwaer_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavigationController>();

    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("John Doe"),
            accountEmail: Text("john.doe@example.com"),
            // currentAccountPicture: CircleAvatar(
            //   backgroundImage: AssetImage('assets/images/avatar.png'),
            // ),
            decoration: BoxDecoration(color: Colors.blue),
          ),
          Expanded(
            child: ListView(
              children: [
                _drawerItem(icon: Icons.home, label: 'Home', index: 0, controller: controller),
                _drawerItem(icon: Icons.business, label: 'Organization', index: 1, controller: controller),
                _drawerItem(icon: Icons.ac_unit, label: 'Branch', index: 2, controller: controller),
                _drawerItem(icon: Icons.account_tree, label: 'Department', index: 3, controller: controller),
                _drawerItem(icon: Icons.person, label: 'User Info', index: 4, controller: controller),
                _drawerItem(icon: Icons.assessment, label: 'Add Asset', index: 5, controller: controller),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.account_circle),
                  title: const Text('Profile'),
                  onTap: () => controller.changePage(6),
                ),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout", style: TextStyle(color: Colors.red)),
            onTap: controller.logout,
          ),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String label,
    required int index,
    required NavigationController controller,
  }) {
    return Obx(() => ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: controller.currentIndex.value == index,
      onTap: () => controller.changePage(index),
    ));
  }
}

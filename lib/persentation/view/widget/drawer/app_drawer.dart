// import 'package:assest_managment/persentation/view_model/drawer_controller/drawer_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class AppDrawer extends GetView<NavigationController> {
//   const AppDrawer({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           UserAccountsDrawerHeader(
//             accountName: const Text("John Doe"),
//             accountEmail: const Text("john.doe@example.com"),
//             decoration: BoxDecoration(
//               color: Theme.of(context).primaryColor, // Use primary color from theme
//             ),
//             currentAccountPicture: CircleAvatar(
//               backgroundColor: Theme.of(context).colorScheme.onPrimary,
//               child: const Icon(Icons.person, color: Colors.white),
//             ),
//           ),
//           Expanded(
//             child: ListView(
//               children: [
//                 _drawerItem(icon: Icons.home, label: 'Home', index: 0, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.business, label: 'Organization', index: 1, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.apartment, label: 'Branch', index: 2, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.account_tree, label: 'Department', index: 3, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.person, label: 'User Info', index: 4, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.devices, label: 'Add Asset', index: 5, theme: Theme.of(context)),
//                 const Divider(),
//                 ListTile(
//                   leading: Icon(Icons.account_circle, color: Theme.of(context).iconTheme.color),
//                   title: Text('Profile', style: Theme.of(context).textTheme.bodyMedium),
//                   onTap: () => controller.changePage(6),
//                 ),
//               ],
//             ),
//           ),
//           const Divider(),
//           ListTile(
//             leading: const Icon(Icons.logout, color: Colors.red),
//             title: Text(
//               "Logout",
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.red),
//             ),
//             onTap: controller.logout,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _drawerItem({
//     required IconData icon,
//     required String label,
//     required int index,
//     required ThemeData theme,
//   }) {
//     return Obx(() => ListTile(
//       leading: Icon(icon, color: theme.iconTheme.color),
//       title: Text(label, style: theme.textTheme.bodyMedium),
//       selected: controller.currentIndex.value == index,
//       selectedTileColor: theme.primaryColorLight.withOpacity(0.2),
//       selectedColor: theme.primaryColor,
//       onTap: () => controller.changePage(index),
//     ));
//   }
// }

import 'package:assest_managment/core/constants/color_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/persentation/view_model/drawer_controller/drawer_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}



class _AppDrawerState extends State<AppDrawer> {
  String? userName = 'Guest User';
  String? userEmail = 'No Email';
  String? userProfile = '';
  String? userRole = '';

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    await SharedPreference.init(); // Make sure prefs are initialized
    setState(() {
      userName = SharedPreference.getUserName() ?? 'Guest User';
      userEmail = SharedPreference.getUserEmail() ?? 'No Email';
      userProfile = SharedPreference.userProfileImage();
      userRole = SharedPreference.getUserRole() ?? ''; // <-- Fetch userRole
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavigationController>();
    final Color headerColor = Theme.of(context).primaryColorDark;
    final Color lightBackground = headerColor.withOpacity(0.05);
    final RxString selectedModule = ''.obs;


    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(userName ?? ''),
            accountEmail: Text(userEmail ?? ''),
            decoration:  BoxDecoration(
              //color: AppColors.shade500BlueColor,
              color: headerColor,
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: (userProfile != null && userProfile!.isNotEmpty)
                  ? NetworkImage(userProfile!)
                  : null,
              child: (userProfile == null || userProfile!.isEmpty)
                  ? Text(
                (userName != null && userName!.isNotEmpty
                    ? userName![0].toUpperCase()
                    : '?'),
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              )
                  : null,
            ),
          ),
          Expanded(
            child: ListView(
              physics: ClampingScrollPhysics(),
              children: [
                _drawerItem(icon: Icons.house, label: 'Dashboard', index: 0, theme: Theme.of(context)),

                // List for SuperAdmin
                if (userRole == 'SUPERADMIN') ...[
                  _drawerItem(icon: Icons.groups, label: 'User Registration', index: 1, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.business, label: 'Organization', index: 2, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.share, label: 'Branch', index: 3, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.shopping_bag_outlined, label: 'Department', index: 4, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.add_box, label: 'Add Asset', index: 5, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.web_asset, label: 'Assign Asset', index: 6, theme: Theme.of(context)),
                ],

                // List for Admin
                if (userRole == 'ADMIN' || userRole == 'MANAGER') ...[
                  _drawerItem(icon: Icons.groups, label: 'User Registration', index: 1, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.share , label: 'Branch', index: 3, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.shopping_bag_outlined, label: 'Department', index: 4, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.add_box, label: 'Add Asset', index: 5, theme: Theme.of(context)),
                  _drawerItem(icon: Icons.web_asset, label: 'Assign Asset', index: 6, theme: Theme.of(context)),
                ],

                const Divider(),
                ListTile(
                  leading: Icon(Icons.account_circle, color: controller.currentIndex.value == 7
                      ? Colors.blue
                      : Colors.black,),
                  title: Obx(() => Text(
                    'Profile',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: controller.currentIndex.value == 7
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: controller.currentIndex.value == 7
                          ? Colors.blue
                          : Colors.black,
                    ),
                  )),
                  onTap: () => controller.changePage(7),
                  selected: controller.currentIndex.value == 7,
                  selectedTileColor: Theme.of(context).primaryColorLight.withOpacity(0.2),
                ),

                // ListTile(
                //   leading: Icon(Icons.account_circle, color: Theme.of(context).iconTheme.color),
                //   title: Text('Profile', style: theme.textTheme.bodyMedium?.copyWith(
                //       fontWeight: controller.currentIndex.value == index
                //           ? FontWeight.bold
                //           : FontWeight.normal,
                //       color: controller.currentIndex.value == index
                //           ? Colors.blue
                //           : Colors.lightBlue
                //   ),),
                //   onTap: () => controller.changePage(6),
                // ),
              ],
            ),
          ),


          // Expanded(
          //   child: ListView(
          //     children: [
          //       _drawerItem(icon: Icons.home, label: 'Home', index: 0, theme: Theme.of(context)),
          //
          //       // Only show 'Organization' module if NOT Admin
          //       if (userRole != 'Admin')
          //         _drawerItem(icon: Icons.business, label: 'Organization', index: 1, theme: Theme.of(context)),
          //
          //       // These will always show but in your page logic, you can filter them by orgId
          //       _drawerItem(icon: Icons.apartment, label: 'Branch', index: 2, theme: Theme.of(context)),
          //       _drawerItem(icon: Icons.account_tree, label: 'Department', index: 3, theme: Theme.of(context)),
          //       _drawerItem(icon: Icons.person, label: 'User Info', index: 4, theme: Theme.of(context)),
          //       _drawerItem(icon: Icons.devices, label: 'Add Asset', index: 5, theme: Theme.of(context)),
          //
          //       const Divider(),
          //       ListTile(
          //         leading: Icon(Icons.account_circle, color: Theme.of(context).iconTheme.color),
          //         title: Text('Profile', style: Theme.of(context).textTheme.bodyMedium),
          //         onTap: () => controller.changePage(6),
          //       ),
          //     ],
          //   ),
          // ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(
              "Logout",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.red),
            ),
            onTap: () {
              DialogsBox.showLogoutDialog(
                context: context,
                onCancel: () => Get.back(),
                onConfirm: () {
                  Get.back(); // Close the dialog
                  controller.logout(); // Call your logout logic
                },
              );
            },
          ),

          // ListTile(
          //   leading: const Icon(Icons.logout, color: Colors.red),
          //   title: Text(
          //     "Logout",
          //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.red),
          //   ),
          //   onTap: controller.logout,
          // ),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String label,
    required int index,
    required ThemeData theme,
  }) {
    final controller = Get.find<NavigationController>();
    return Obx(() => ListTile(
      leading: Icon(icon,
          color: controller.currentIndex.value == index
              ? Colors.blue
              : Colors.black
      ),
      title: Text(label, style: theme.textTheme.bodyMedium?.copyWith(
        fontWeight: controller.currentIndex.value == index
            ? FontWeight.bold
            : FontWeight.normal,
        color: controller.currentIndex.value == index
          ? Colors.blue
            : Colors.black
      ),),
      selected: controller.currentIndex.value == index,
      selectedTileColor: theme.primaryColorLight.withOpacity(0.2),
      selectedColor: theme.primaryColor,
      onTap: () => controller.changePage(index),
    ));
  }
}


// class _AppDrawerState extends State<AppDrawer> {
//   String? userName = 'Guest User';
//   String? userEmail = 'No Email';
//   String? userProfile = '';
//
//   @override
//   void initState() {
//     super.initState();
//     loadUserData();
//   }
//
//   Future<void> loadUserData() async {
//     await SharedPreference.init(); // Make sure prefs are initialized
//     setState(() {
//       userName = SharedPreference.getUserName() ?? 'Guest User';
//       userEmail = SharedPreference.getUserEmail() ?? 'No Email';
//       userProfile = SharedPreference.userProfileImage(); // Could be null
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<NavigationController>();
//
//     return Drawer(
//       child: Column(
//         children: [
//           UserAccountsDrawerHeader(
//             accountName: Text(userName ?? ''),
//             accountEmail: Text(userEmail ?? ''),
//             decoration: BoxDecoration(
//               color: Theme.of(context).primaryColor,
//             ),
//             // currentAccountPicture: CircleAvatar(
//             //   backgroundColor: Theme.of(context).colorScheme.onPrimary,
//             //   backgroundImage: (userProfile != null && userProfile!.isNotEmpty)
//             //       ? NetworkImage(userProfile!)
//             //       : null,
//             //   child: (userProfile == null || userProfile!.isEmpty)
//             //       ? const Icon(Icons.person, color: Colors.white)
//             //       : null,
//             // ),
//             currentAccountPicture: CircleAvatar(
//               //backgroundColor: Theme.of(context).colorScheme.onPrimary,
//               backgroundImage: (userProfile != null && userProfile!.isNotEmpty)
//                   ? NetworkImage(userProfile!)
//                   : null,
//               child: (userProfile == null || userProfile!.isEmpty)
//                   ? Text(
//                 (userName != null && userName!.isNotEmpty ? userName![0].toUpperCase() : '?'),
//                 style: const TextStyle(
//                   color: Color(0xFF6A4FB6),
//                   fontWeight: FontWeight.bold,
//                   fontSize: 24,
//                 ),
//               )
//                   : null,
//             ),
//           ),
//           Expanded(
//             child: ListView(
//               children: [
//                 _drawerItem(icon: Icons.home, label: 'Home', index: 0, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.business, label: 'Organization', index: 1, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.apartment, label: 'Branch', index: 2, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.account_tree, label: 'Department', index: 3, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.person, label: 'User Info', index: 4, theme: Theme.of(context)),
//                 _drawerItem(icon: Icons.devices, label: 'Add Asset', index: 5, theme: Theme.of(context)),
//                 const Divider(),
//                 ListTile(
//                   leading: Icon(Icons.account_circle, color: Theme.of(context).iconTheme.color),
//                   title: Text('Profile', style: Theme.of(context).textTheme.bodyMedium),
//                   onTap: () => controller.changePage(6),
//                 ),
//               ],
//             ),
//           ),
//           const Divider(),
//           ListTile(
//             leading: const Icon(Icons.logout, color: Colors.red),
//             title: Text(
//               "Logout",
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.red),
//             ),
//             onTap: controller.logout,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _drawerItem({
//     required IconData icon,
//     required String label,
//     required int index,
//     required ThemeData theme,
//   }) {
//     final controller = Get.find<NavigationController>();
//     return Obx(() => ListTile(
//       leading: Icon(icon, color: theme.iconTheme.color),
//       title: Text(label, style: theme.textTheme.bodyMedium),
//       selected: controller.currentIndex.value == index,
//       selectedTileColor: theme.primaryColorLight.withOpacity(0.2),
//       selectedColor: theme.primaryColor,
//       onTap: () => controller.changePage(index),
//     ));
//   }
// }

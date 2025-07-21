// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/dialog_box_widget.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
// import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:get/get.dart';
//
// import 'create_user_view.dart';
//
// class UserInfoView extends GetView<UserController> {
//    const UserInfoView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           centerTitle: true,
//           title: const Text(AppString.userInfo)
//       ),
//       drawer: const AppDrawer(),
//       body:  Obx((){
//         if (controller.isLoading.value) {
//           return Center(child:  Helper.platformProgressWidget());
//         }
//
//         if (controller.userList.isEmpty) {
//           return  const Center(child: Text(AppString.noUsers));
//         }
//           return Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//                 child: TextField(
//                   controller: controller.userSearchController,
//                   onSubmitted: (val) {
//                     controller.fetchUsers(search: val.trim());
//                   },
//                   decoration: InputDecoration(
//                     hintText: "Search user name...",
//                     prefixIcon: const Icon(Icons.search),
//                     suffixIcon: controller.userSearchController.text.isNotEmpty
//                         ? IconButton(
//                       icon: const Icon(Icons.clear),
//                       onPressed: () {
//                         controller.userSearchController.clear();
//                         controller.fetchUsers(search: '');
//                       },
//                     )
//                         : null,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.r),
//                     ),
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: SlidableAutoCloseBehavior(
//                   child: ListView.separated(
//                     controller: controller.scrollController,
//                       padding:  EdgeInsets.all(Dimensions.px12.r),
//                       separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
//                       itemCount: controller.userList.length + (controller.isPaginationLoading.value ? 1 : 0),
//                       //itemCount: controller.userList.length,
//                       itemBuilder: (context, index) {
//                         if (index == controller.userList.length) {
//                           return const Padding(
//                             padding: EdgeInsets.all(16.0),
//                             child: Center(child: CircularProgressIndicator()),
//                           );
//                         }
//                         final user = controller.userList[index];
//                     //    final dummyUser = controller.dummyUserList[index];
//                         return Slidable(
//                           key: ValueKey(user.id),
//                           endActionPane: ActionPane(
//                             motion: const ScrollMotion(),
//                             children: [
//                               SlidableAction(
//                                 onPressed: (_) => Get.to(() => CreateUserPage(user: user, isEdit: true)),
//                                 backgroundColor: Colors.blue.shade100,
//                                 foregroundColor: Colors.blue.shade800,
//                                 icon: Icons.edit,
//                                 borderRadius: BorderRadius.circular(Dimensions.px12.r),
//                               ),
//
//                               SlidableAction(
//                                 onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
//                                   context: context,
//                                   name: user.userName,
//                                   title: AppString.user,
//                                   subtitle: '',
//                                   // onConfirm: () => controller.deleteUser(user.id),
//                                   // onCancel: () {},
//                                   onConfirm: () async {
//                                     Navigator.of(context).pop(); // Close the dialog first
//                                     await controller.deleteUser(user.id); // Then perform deletion
//                                   },
//                                   onCancel: () {
//                                     Navigator.of(context).pop(); // Just close the dialog
//                                   },
//                                 ),
//                                 backgroundColor: Colors.red,
//                                 icon: Icons.delete,
//                               ),
//                             ],
//                           ),
//                           child: Card(
//                             child: ListTile(
//                               contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                               leading: CircleAvatar(
//                                 backgroundColor: Colors.blue.shade50,
//                                 child: Text(
//                                   '${index + 1}',
//                                   style: TextStyle(
//                                     color: Colors.blue.shade800,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                               title: Text(user.userName, style: Theme.of(context).textTheme.titleMedium),
//                               subtitle: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                    SizedBox(height: Dimensions.px4.h),
//                                   Text(user.company?.organizationName ?? '', style: Theme.of(context).textTheme.bodySmall),
//                                   Text(user.userRole, style: Theme.of(context).textTheme.bodySmall),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );}),
//                 ),
//               ),
//             ],
//           );
//                 }),
//       floatingActionButton: Obx(() => controller.isLoading.value
//                ?   const SizedBox.shrink()
//                :FloatingActionButton(
//         onPressed: () => Get.to(() =>  const CreateUserPage(isEdit: false,)),
//         child: const Icon(Icons.add),
//       )),
//       // floatingActionButton: Obx(() => controller.isLoading.value
//       //     ?   const SizedBox.shrink()
//       //     :FloatingActionButton(
//       //   onPressed: controller.isLoading.value
//       //       ? null
//       //       : () => const CreateUserPage(isEdit: false,),
//       //   child:  const Icon(Icons.add),
//       // )),
//     );
//   }
// }

//with superadmin check


// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/dialog_box_widget.dart';
// import 'package:assest_managment/core/utils/helper.dart';
// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
// import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:get/get.dart';
//
// import 'create_user_view.dart';
//
// class UserInfoView extends GetView<UserController> {
//   const UserInfoView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';
//
//     return Scaffold(
//       appBar: AppBar(centerTitle: true, title: const Text(AppString.userInfo)),
//       drawer: const AppDrawer(),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: Helper.platformProgressWidget());
//         }
//
//         if (controller.userList.isEmpty) {
//           return const Center(child: Text(AppString.noUsers));
//         }
//
//         return Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//               child: TextField(
//                 controller: controller.userSearchController,
//                 onSubmitted: (val) {
//                   controller.fetchUsers(search: val.trim());
//                 },
//                 decoration: InputDecoration(
//                   hintText: "Search user name...",
//                   prefixIcon: const Icon(Icons.search),
//                   suffixIcon: controller.userSearchController.text.isNotEmpty
//                       ? IconButton(
//                     icon: const Icon(Icons.clear),
//                     onPressed: () {
//                       controller.userSearchController.clear();
//                       controller.fetchUsers(search: '');
//                     },
//                   )
//                       : null,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10.r),
//                   ),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: SlidableAutoCloseBehavior(
//                 child: ListView.separated(
//                   controller: controller.scrollController,
//                   padding: EdgeInsets.all(Dimensions.px12.r),
//                   separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
//                   itemCount: controller.userList.length +
//                       (controller.isPaginationLoading.value ? 1 : 0),
//                   itemBuilder: (context, index) {
//                     if (index == controller.userList.length) {
//                       return const Padding(
//                         padding: EdgeInsets.all(16.0),
//                         child: Center(child: CircularProgressIndicator()),
//                       );
//                     }
//                     final user = controller.userList[index];
//
//                     return Slidable(
//                       key: ValueKey(user.id),
//                       endActionPane: isSuperAdmin
//                           ? null
//                           : ActionPane(
//                         motion: const ScrollMotion(),
//                         children: [
//                           SlidableAction(
//                             onPressed: (_) =>
//                                 Get.to(() => CreateUserPage(user: user, isEdit: true)),
//                             backgroundColor: Colors.blue.shade100,
//                             foregroundColor: Colors.blue.shade800,
//                             icon: Icons.edit,
//                             borderRadius: BorderRadius.circular(Dimensions.px12.r),
//                           ),
//                           SlidableAction(
//                             onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
//                               context: context,
//                               name: user.userName,
//                               title: AppString.user,
//                               subtitle: '',
//                               onConfirm: () async {
//                                 Navigator.of(context).pop();
//                                 await controller.deleteUser(user.id);
//                               },
//                               onCancel: () {
//                                 Navigator.of(context).pop();
//                               },
//                             ),
//                             backgroundColor: Colors.red.shade100,
//                             icon: Icons.delete,
//                             foregroundColor: Colors.red.shade800,
//                             borderRadius: BorderRadius.circular(Dimensions.px12.r),
//                           ),
//                         ],
//                       ),
//
//
//                       child: Card(
//                         child: ListTile(
//                           contentPadding:
//                           const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                           leading: CircleAvatar(
//                             backgroundColor: Colors.blue.shade50,
//                             child: Text(
//                               '${index + 1}',
//                               style: TextStyle(
//                                 color: Colors.blue.shade800,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                           title: Text(user.userName,
//                               style: Theme.of(context).textTheme.titleMedium),
//                           subtitle: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SizedBox(height: Dimensions.px4.h),
//                               Text(user.company?.organizationName ?? '',
//                                   style: Theme.of(context).textTheme.bodySmall),
//                               Text(user.userRole,
//                                   style: Theme.of(context).textTheme.bodySmall),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//
//       // Disable FAB for SuperAdmin
//       floatingActionButton: Obx(() => controller.isLoading.value || isSuperAdmin
//           ? const SizedBox.shrink()
//           : FloatingActionButton(
//         onPressed: () => Get.to(() => const CreateUserPage(isEdit: false)),
//         child: const Icon(Icons.add),
//       )),
//     );
//   }
// }
//

//without superadmin check
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/persentation/view/user_info/widget/user_filter_bottom_sheet.dart';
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
      //appBar: AppBar(centerTitle: true, title: const Text(AppString.userInfo)),
      appBar: AppBar(
        centerTitle: true,
        title: const Text(AppString.userRegistration),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                ),
                isScrollControlled: true,
                builder: (_) => UserFilterBottomSheet(),
              );
            },
          ),
        ],
      ),

      drawer: const AppDrawer(),
      body: Obx(() {
        return Column(
          children: [
            // 🔍 Always show search bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: controller.userSearchController,
                onSubmitted: (val) {
                  controller.fetchUsers(search: val.trim());
                },
                decoration: InputDecoration(
                  hintText: "Search user name...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: controller.userSearchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () async {
                      controller.isLoading.value = true;
                      controller.userSearchController.clear();
                      await controller.fetchUsers(search: '');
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

            // 🔄 Main content
            Expanded(
              child: controller.isLoading.value
                  ? Center(child: Helper.platformProgressWidget())
                  : controller.userList.length == 0
                  ? const Center(child: Text(AppString.noUsers))
                  : SlidableAutoCloseBehavior(
                child: ListView.separated(
                  controller: controller.scrollController,
                  padding: EdgeInsets.all(Dimensions.px12.r),
                  separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
                  itemCount: controller.userList.length +
                      (controller.isPaginationLoading.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == controller.userList.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final user = controller.userList[index];
                    return Slidable(
                      key: ValueKey(user.id),
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (_) => Get.to(() =>
                                CreateUserPage(user: user, isEdit: true)),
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
                              onConfirm: () async {
                                Navigator.of(context).pop();
                                await controller.deleteUser(user.id);
                              },
                              onCancel: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            backgroundColor: Colors.red.shade100,
                            icon: Icons.delete,
                            foregroundColor: Colors.red.shade800,
                            borderRadius: BorderRadius.circular(Dimensions.px12.r),
                          ),
                        ],
                      ),
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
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
                          title: Text(user.userName,
                              style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: Dimensions.px4.h),
                              Text(user.company?.organizationName ?? '',
                                  style: Theme.of(context).textTheme.bodySmall),
                              Text(user.userRole,
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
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
      // body: Obx(() {
      //   if (controller.isLoading.value) {
      //     return Center(child: Helper.platformProgressWidget());
      //   }
      //
      //   if (controller.userList.isEmpty) {
      //     return const Center(child: Text(AppString.noUsers));
      //   }
      //
      //   return Column(
      //     children: [
      //       Padding(
      //         padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      //         child: TextField(
      //           controller: controller.userSearchController,
      //           onSubmitted: (val) {
      //             controller.fetchUsers(search: val.trim());
      //           },
      //           decoration: InputDecoration(
      //             hintText: "Search user name...",
      //             prefixIcon: const Icon(Icons.search),
      //             suffixIcon: controller.userSearchController.text.isNotEmpty
      //                 ? IconButton(
      //               icon: const Icon(Icons.clear),
      //               onPressed: () {
      //                 controller.userSearchController.clear();
      //                 controller.fetchUsers(search: '');
      //               },
      //             )
      //                 : null,
      //             border: OutlineInputBorder(
      //               borderRadius: BorderRadius.circular(10.r),
      //             ),
      //             focusedBorder: OutlineInputBorder(
      //               borderSide: const BorderSide(color: Colors.blue, width: 2),
      //               borderRadius: BorderRadius.circular(8),
      //             ),
      //           ),
      //           cursorColor: Colors.blue,
      //         ),
      //       ),
      //       Expanded(
      //         child: SlidableAutoCloseBehavior(
      //           child: ListView.separated(
      //             physics: ClampingScrollPhysics(),
      //             controller: controller.scrollController,
      //             padding: EdgeInsets.all(Dimensions.px12.r),
      //             separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
      //             itemCount: controller.userList.length +
      //                 (controller.isPaginationLoading.value ? 1 : 0),
      //             itemBuilder: (context, index) {
      //               if (index == controller.userList.length) {
      //                 return const Padding(
      //                   padding: EdgeInsets.all(16.0),
      //                   child: Center(child: CircularProgressIndicator()),
      //                 );
      //               }
      //
      //               final user = controller.userList[index];
      //
      //               return Slidable(
      //                 key: ValueKey(user.id),
      //                 endActionPane: ActionPane(
      //                   motion: const ScrollMotion(),
      //                   children: [
      //                     SlidableAction(
      //                       onPressed: (_) =>
      //                           Get.to(() => CreateUserPage(user: user, isEdit: true)),
      //                       backgroundColor: Colors.blue.shade100,
      //                       foregroundColor: Colors.blue.shade800,
      //                       icon: Icons.edit,
      //                       borderRadius: BorderRadius.circular(Dimensions.px12.r),
      //                     ),
      //                     SlidableAction(
      //                       onPressed: (_) => DialogsBox.showDeleteSelectedDialog(
      //                         context: context,
      //                         name: user.userName,
      //                         title: AppString.user,
      //                         subtitle: '',
      //                         onConfirm: () async {
      //                           Navigator.of(context).pop();
      //                           await controller.deleteUser(user.id);
      //                         },
      //                         onCancel: () {
      //                           Navigator.of(context).pop();
      //                         },
      //                       ),
      //                       backgroundColor: Colors.red.shade100,
      //                       icon: Icons.delete,
      //                       foregroundColor: Colors.red.shade800,
      //                       borderRadius: BorderRadius.circular(Dimensions.px12.r),
      //                     ),
      //                   ],
      //                 ),
      //                 child: Card(
      //                   child: ListTile(
      //                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      //                     leading: CircleAvatar(
      //                       backgroundColor: Colors.blue.shade50,
      //                       child: Text(
      //                         '${index + 1}',
      //                         style: TextStyle(
      //                           color: Colors.blue.shade800,
      //                           fontWeight: FontWeight.bold,
      //                         ),
      //                       ),
      //                     ),
      //                     title: Text(user.userName,
      //                         style: Theme.of(context).textTheme.titleMedium),
      //                     subtitle: Column(
      //                       crossAxisAlignment: CrossAxisAlignment.start,
      //                       children: [
      //                         SizedBox(height: Dimensions.px4.h),
      //                         Text(user.company?.organizationName ?? '',
      //                             style: Theme.of(context).textTheme.bodySmall),
      //                         Text(user.userRole,
      //                             style: Theme.of(context).textTheme.bodySmall),
      //                       ],
      //                     ),
      //                   ),
      //                 ),
      //               );
      //             },
      //           ),
      //         ),
      //       ),
      //     ],
      //   );
      // }),
      floatingActionButton: Obx(() => controller.isLoading.value
          ? const SizedBox.shrink()
          : FloatingActionButton(
        onPressed: () => Get.to(() => const CreateUserPage(isEdit: false)),
        child: const Icon(Icons.add),
      )),
    );
  }
}

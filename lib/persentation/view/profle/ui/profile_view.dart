// import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
// import 'package:flutter/material.dart';
//
// class ProfileView extends StatelessWidget {
//   const ProfileView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       appBar: AppBar(title: const Text("Profile")),
//       drawer: const AppDrawer(),
//       body: const Center(child: Text("This is the Profile Page", style: TextStyle(fontSize: 18))),
//     );
//   }
// }
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final String role = SharedPreference.getUserRole();
//
//     // Show details only if role is USER
//     if (role != 'USER') {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('My Profile'),
//           centerTitle: true,
//         ),
//         body: const Center(
//           child: Text('You do not have permission to view profile details.'),
//         ),
//       );
//     }
//
//     // Get all user fields from SharedPreferences
//     final String? id = SharedPreference.userId();
//     final String? name = SharedPreference.getUserName();
//     final String? email = SharedPreference.getUserEmail();
//     final String? phone = SharedPreference.getUserMobileNumber();
//     final String? isdCode = SharedPreference.getUserISDCode();
//     final String? status = SharedPreference.getUserStatus();
//     final String? userRole = role;
//     final String? image = SharedPreference.userProfileImage();
//     final String? isEmailVerified = SharedPreference.getUserEmailVerified()?.toString();
//     final String? deleted = SharedPreference.getUserDeleted()?.toString();
//     final String? deletedAt = SharedPreference.getUserDeletedAt();
//     final String? createdAt = SharedPreference.getUserCreatedAt();
//     final String? updatedAt = SharedPreference.getUserUpdatedAt();
//     final String? branchId = SharedPreference.getUserBranchId();
//     final String? departmentId = SharedPreference.getUserDepartmentId();
//     final String? companyId = SharedPreference.getUserCompanyId();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My Profile'),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 1,
//         foregroundColor: Colors.black,
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: Dimensions.px16.r,
//           vertical: Dimensions.px10.h,
//         ),
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     Center(
//                       child: CircleAvatar(
//                         radius: Dimensions.px50.r,
//                         backgroundImage: (image != null && image.isNotEmpty)
//                             ? NetworkImage(image)
//                             : null,
//                         backgroundColor: Colors.blue.shade50,
//                         child: (image == null || image.isEmpty)
//                             ? Text(
//                           (name != null && name.isNotEmpty ? name[0].toUpperCase() : '?'),
//                           style: TextStyle(
//                             fontSize: Dimensions.px28.sp,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.blueAccent,
//                           ),
//                         )
//                             : null,
//                       ),
//                     ),
//                     SizedBox(height: Dimensions.px20.h),
//
//                     // All Profile Fields
//                     profileTile('ID', id),
//                     profileTile('Name', name),
//                     profileTile('Phone', phone),
//                     profileTile('ISD Code', isdCode),
//                     profileTile('Email', email),
//                     profileTile('Role', userRole),
//                     profileTile('Status', status),
//                     profileTile('Email Verified', isEmailVerified),
//                     profileTile('Deleted', deleted),
//                     profileTile('Deleted At', deletedAt),
//                     profileTile('Created At', createdAt),
//                     profileTile('Updated At', updatedAt),
//                     profileTile('Branch ID', branchId),
//                     profileTile('Department ID', departmentId),
//                     profileTile('Company ID', companyId),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: Dimensions.px20.h),
//             Center(
//               child: ElevatedButton.icon(
//                 icon: const Icon(Icons.logout, color: Colors.white),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 12.h),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8.r),
//                   ),
//                 ),
//                 label: Text(
//                   'Logout',
//                   style: TextStyle(fontSize: 16.sp, color: Colors.white),
//                 ),
//                 onPressed: () {
//                   DialogsBox.showLogoutDialog(
//                     context: context,
//                     onCancel: () => Get.back(),
//                     onConfirm: () {
//                       SharedPreference.clearAll();
//                       Get.offAllNamed(Routes.loginViewRoute);
//                     },
//                   );
//                 },
//               ),
//             ),
//             SizedBox(height: Dimensions.px20.h),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget profileTile(String label, String? value) {
//     return Container(
//       width: double.infinity,
//       margin: EdgeInsets.only(bottom: Dimensions.px12.h),
//       padding: EdgeInsets.symmetric(
//         horizontal: Dimensions.px16.w,
//         vertical: Dimensions.px14.h,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(Dimensions.px10.r),
//         border: Border.all(color: Colors.grey.shade300),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.shade50,
//             blurRadius: 5,
//             spreadRadius: 0.5,
//             offset: const Offset(0, 2),
//           )
//         ],
//       ),
//       child: Row(
//         children: [
//           Text(
//             "$label: ",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: Dimensions.px15.sp,
//               color: Colors.black87,
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value ?? 'Not Available',
//               style: TextStyle(
//                 fontSize: Dimensions.px15.sp,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final String? name = SharedPreference.getUserName();
    final String? email = SharedPreference.getUserEmail();
    final String? phone = SharedPreference.getUserMobileNumber();
    final String role = SharedPreference.getUserRole();
    final String? profileImage = SharedPreference.userProfileImage();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('My Profile'),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.logout, color: Colors.redAccent, semanticLabel: 'Logout'),
        //     tooltip: 'Logout',
        //     onPressed: () {
        //       SharedPreference.clearAll();
        //       Get.offAllNamed(Routes.loginViewRoute);
        //     },
        //   ),
        // ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.px16.r,
          vertical: Dimensions.px10.h,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                child: Column(
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: Dimensions.px50.r,
                        backgroundImage: (profileImage != null && profileImage.isNotEmpty)
                            ? NetworkImage(profileImage)
                            : null,
                        backgroundColor: Colors.blue.shade50,
                        child: (profileImage == null || profileImage.isEmpty)
                            ? Text(
                          (name != null && name.isNotEmpty ? name[0].toUpperCase() : '?'),
                          style: TextStyle(
                            fontSize: Dimensions.px28.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        )
                            : null,
                      ),
                    ),
                    SizedBox(height: Dimensions.px20.h),
                    profileTile('Name', name),
                    profileTile('Email', email),
                    profileTile('Phone', phone),
                    profileTile('Role', role),
                  ],
                ),
              ),
            ),
            SizedBox(height: Dimensions.px20.h),
            // Center(
            //   child: ElevatedButton.icon(
            //     icon: const Icon(Icons.logout, color: Colors.white),
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: Colors.redAccent,
            //       padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 12.h),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(8.r),
            //       ),
            //     ),
            //     label: Text(
            //       'Logout',
            //       style: TextStyle(fontSize: 16.sp, color: Colors.white),
            //     ),
            //     onPressed: () {
            //       DialogsBox.showLogoutDialog(
            //         context: context,
            //         onCancel: () => Get.back(),
            //         onConfirm: () {
            //           SharedPreference.clearAll();
            //           Get.offAllNamed(Routes.loginViewRoute);
            //         },
            //       );
            //     },
            //
            //     // onPressed: () {
            //     //   Get.defaultDialog(
            //     //     title: "Logout",
            //     //     middleText: "Are you sure you want to logout?",
            //     //     textConfirm: "Yes",
            //     //     textCancel: "Cancel",
            //     //     confirmTextColor: Colors.white,
            //     //     buttonColor: Colors.redAccent,
            //     //     onConfirm: () {
            //     //       SharedPreference.clearAll();
            //     //       Get.offAllNamed(Routes.loginViewRoute);
            //     //     },
            //     //   );
            //     // },
            //   ),
            // ),

            SizedBox(height: Dimensions.px20.h),
          ],
        ),
      ),

      // body: Padding(
      //   padding: EdgeInsets.symmetric(
      //     horizontal: Dimensions.px16.r,
      //     vertical: Dimensions.px10.h,
      //   ),
      //   child: SingleChildScrollView(
      //     child: Column(
      //       children: [
      //         Center(
      //           child: CircleAvatar(
      //             radius: Dimensions.px50.r,
      //             backgroundImage: (profileImage != null && profileImage.isNotEmpty)
      //                 ? NetworkImage(profileImage)
      //                 : null,
      //             backgroundColor: Colors.blue.shade50,
      //             child: (profileImage == null || profileImage.isEmpty)
      //                 ? Text(
      //               (name != null && name.isNotEmpty ? name[0].toUpperCase() : '?'),
      //               style: TextStyle(
      //                 fontSize: Dimensions.px28.sp,
      //                 fontWeight: FontWeight.bold,
      //                 color: Colors.blueAccent,
      //               ),
      //             )
      //                 : null,
      //           ),
      //         ),
      //         SizedBox(height: Dimensions.px20.h),
      //         profileTile('Name', name),
      //         profileTile('Email', email),
      //         profileTile('Phone', phone),
      //         profileTile('Role', role),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }

  Widget profileTile(String label, String? value) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: Dimensions.px12.h),
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.px16.w,
        vertical: Dimensions.px14.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(Dimensions.px10.r),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade50,
            blurRadius: 5,
            spreadRadius: 0.5,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: Dimensions.px15.sp,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: Text(
              value ?? 'Not Available',
              style: TextStyle(
                fontSize: Dimensions.px15.sp,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

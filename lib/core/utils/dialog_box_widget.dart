// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class DialogsBox {
//   static Future<void> showDeleteSelectedDialog({
//     required BuildContext context,
//     required String name,
//     required String title,
//     required String subtitle,
//     required Function()? onConfirm,
//     required Function()? onCancel,
//   }) async {
//     Get.dialog(
//       barrierDismissible: false,
//       AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
//         title: Row(
//           children: [
//             const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
//             SizedBox(width: Dimensions.px8.w),
//             Expanded(
//               child: Text(
//                 "${AppString.deleteSelected} $title",
//                 style:  TextStyle(
//                   fontSize: Dimensions.px18.sp,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         content: Text(
//           "${AppString.deleteSelectAlertMessage} $title \"$name\"?",
//           style: const TextStyle(fontSize: 15, color: Colors.black87),
//         ),
//         actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         actions: [
//           TextButton(
//             onPressed: onCancel,
//             child: const Text(AppString.cancel),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red.shade600,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
//             ),
//             onPressed: onConfirm,
//             child: const Text(AppString.deleteSelected),
//           ),
//         ],
//       ),
//     );
//   }
//
//   static Future<void> showDeleteAllDialog({
//     required BuildContext context,
//     required Function()? onConfirm,
//     required Function()? onCancel,
//     required String title,
//     required String subtitle,
//   }) async {
//     Get.dialog(
//       barrierDismissible: false,
//       AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
//         title: Row(
//           children: [
//             const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Text(
//                 "${AppString.deleteAllAlert} $title",
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         content: Text(
//           "${AppString.deleteAlertMessage} $title?",
//           style: const TextStyle(fontSize: 15, color: Colors.black87),
//         ),
//         actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         actions: [
//           TextButton(
//             onPressed: onCancel,
//             child: const Text(AppString.cancel),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red.shade600,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
//             ),
//             onPressed: onConfirm,
//             child: const Text(AppString.deleteAllAlert),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DialogsBox {
  static Future<void> showDeleteSelectedDialog({
    required BuildContext context,
    required String name,
    required String title,
    required String subtitle,
    required Function()? onConfirm,
    required Function()? onCancel,
  }) async {
    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
            SizedBox(width: Dimensions.px8.w),
            Expanded(
              child: Text(
                "${AppString.deleteSelected} $title",
                style: TextStyle(
                  fontSize: Dimensions.px18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          "${AppString.deleteSelectAlertMessage} $title \"$name\"?",
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        actions: [
          TextButton(
            onPressed: onCancel,
            child: const Text(AppString.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
            ),
            onPressed: onConfirm,
            child: const Text(AppString.deleteSelected),
          ),
        ],
      ),
    );
  }

  static Future<void> showDeleteAllDialog({
    required BuildContext context,
    required Function()? onConfirm,
    required Function()? onCancel,
    required String title,
    required String subtitle,
  }) async {
    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                "${AppString.deleteAllAlert} $title",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          "${AppString.deleteAlertMessage} $title?",
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        actions: [
          TextButton(
            onPressed: onCancel,
            child: const Text(AppString.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
            ),
            onPressed: onConfirm,
            child: const Text(AppString.deleteAllAlert),
          ),
        ],
      ),
    );
  }

  static Future<void> showLogoutDialog({
    required BuildContext context,
    required Function()? onConfirm,
    required Function()? onCancel,
  }) async {
    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
        title: Row(
          children: [
            const Icon(Icons.logout, color: Colors.redAccent),
            SizedBox(width: Dimensions.px8.w),
            Expanded(
              child: Text(
                AppString.logout,
                style: TextStyle(
                  fontSize: Dimensions.px18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
        content: const Text(
          "Are you sure you want to logout?",
          style: TextStyle(fontSize: 15, color: Colors.black87),
        ),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        actions: [
          TextButton(
            onPressed: onCancel,
            child: const Text(AppString.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
            ),
            onPressed: onConfirm,
            child: const Text(AppString.logout),
          ),
        ],
      ),
    );
  }
}

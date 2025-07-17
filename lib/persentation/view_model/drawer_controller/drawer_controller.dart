import 'package:assest_managment/core/routing/routes.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:get/get.dart';

class NavigationController extends BaseController {
  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
    switch (index) {
      case 0: Get.offAllNamed(Routes.home); break;
      case 1: Get.offAllNamed(Routes.userInfo); break;
      case 2: Get.offAllNamed(Routes.organization); break;
      case 3: Get.offAllNamed(Routes.branch); break;
      case 4: Get.offAllNamed(Routes.department); break;
      case 5: Get.offAllNamed(Routes.assetView); break;
      case 6: Get.offAllNamed(Routes.assignAsset); break;
      case 7: Get.toNamed(Routes.profile); break;
    }
  }

  void logout() {
    currentIndex.value = 0;
    SharedPreference().signOut();
    Get.offAllNamed(Routes.loginViewRoute);
    Get.snackbar("Logged Out", "You have been successfully logged out",snackPosition: SnackPosition.BOTTOM);
  }
}

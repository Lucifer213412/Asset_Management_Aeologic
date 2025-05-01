import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:get/get.dart';


class UserInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserController>(() => UserController(), fenix: true);
  }
}

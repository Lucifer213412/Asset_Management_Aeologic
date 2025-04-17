import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:get/get.dart';


class UserInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserInfoBinding());
  }
}

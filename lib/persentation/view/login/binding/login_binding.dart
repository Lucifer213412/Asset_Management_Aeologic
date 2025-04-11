import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:get/get.dart';


class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
  }
}

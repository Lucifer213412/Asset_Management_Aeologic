import 'package:assest_managment/persentation/view_model/home_contoller/home_contoller.dart';
import 'package:get/get.dart';



class HomeBinding extends Bindings {
  @override
    void dependencies() {
      Get.lazyPut(() => HomeController());
    }
}


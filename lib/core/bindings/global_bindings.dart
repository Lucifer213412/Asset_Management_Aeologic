import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:assest_managment/persentation/view_model/drawer_controller/drawer_controller.dart';
import 'package:get/get.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NavigationController(), permanent: true);
    Get.lazyPut<AssetController>(() => AssetController(), fenix: true);
  }
}
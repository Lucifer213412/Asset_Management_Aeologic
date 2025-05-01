import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:get/get.dart';


class AssetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssetController>(() => AssetController(), fenix: true);
  }
}

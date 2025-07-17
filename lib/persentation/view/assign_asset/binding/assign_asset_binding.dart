import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:assest_managment/persentation/view_model/assign_asset_controller/assign_asset_controller.dart';
import 'package:get/get.dart';


class AssignAssetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssignAssetController>(() => AssignAssetController(), fenix: true);
  }
}

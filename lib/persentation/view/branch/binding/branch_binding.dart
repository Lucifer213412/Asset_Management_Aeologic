import 'package:assest_managment/persentation/view_model/branch_controller/branch_controller.dart';
import 'package:get/get.dart';


class BranchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BranchController());
  }
}

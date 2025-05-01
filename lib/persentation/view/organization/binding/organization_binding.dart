import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:assest_managment/persentation/view_model/organization_controller/organization_controller.dart';
import 'package:get/get.dart';


class OrganizationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrganizationController>(() => OrganizationController());
  }
}

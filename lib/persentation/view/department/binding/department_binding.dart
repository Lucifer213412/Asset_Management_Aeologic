import 'package:assest_managment/persentation/view_model/department_controller/department_controller.dart';
import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:get/get.dart';


class DepartmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DepartmentController());
  }
}

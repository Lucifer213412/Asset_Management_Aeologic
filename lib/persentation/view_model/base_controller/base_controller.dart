import 'package:get/get.dart';

class BaseController extends GetxController {
  Rx<bool> isLoading = Rx(false);


  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

}

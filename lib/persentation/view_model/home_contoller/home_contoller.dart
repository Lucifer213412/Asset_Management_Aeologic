import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/string_constant.dart';
import '../../../domain/usecases/home_usecases.dart';
import '../base_controller/base_controller.dart';

class HomeController extends BaseController with GetSingleTickerProviderStateMixin{



  Timer? timer;
  final List<Tab> myTabs = const <Tab>[

  ];
  late TabController tabController;

  @override
  void onInit() {
    tabController = TabController(vsync: this, length: 2);
    super.onInit();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // void toggleNavBarSelection(int index) {
  //   selectedBottomNavIndex.value = index;
  // }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
  void editCustomer(String name, String mobile) {
    Home home = Home();
    home.executeEditCustomer(name, mobile);
  }
}
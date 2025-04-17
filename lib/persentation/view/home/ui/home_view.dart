import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/persentation/view/home/ui/home_chart.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/home_contoller/home_contoller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Chart')),
      drawer: AppDrawer(),
      body: Center(child: const HomeChart()),
    );
  }
}

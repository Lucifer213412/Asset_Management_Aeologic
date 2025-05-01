import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/persentation/view/home/ui/home_chart.dart';
import 'package:assest_managment/persentation/view/home/widget/dashboard_grid_widget.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/home_contoller/home_contoller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController()); // called once during screen creation

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      drawer: AppDrawer(),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              DashboardGrid(),
              SizedBox(height: 20),
              Text(
                "Asset Overview",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              SizedBox(height: 10),
              HomeChart(), // no more controller lookup needed
            ],
          ),
        ),
      ),
    );
  }
}

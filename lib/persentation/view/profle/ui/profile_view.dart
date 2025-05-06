import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      drawer: const AppDrawer(),
      body: const Center(child: Text("This is the Profile Page", style: TextStyle(fontSize: 18))),
    );
  }
}

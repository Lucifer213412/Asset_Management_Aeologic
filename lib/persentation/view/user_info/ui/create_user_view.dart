import 'package:assest_managment/core/constants/validators.dart';
import 'package:assest_managment/persentation/view/user_info/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/user_info_controller/user_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CreateUserPage extends StatelessWidget {
  final controller = Get.find<UserController>();
  final _formKey = GlobalKey<FormState>();

  CreateUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create User")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomInputField(
                controller: controller.nameController,
                label: "Username",
                inputType: TextInputType.name,
                validator: Validators.validateName,
              ),
              const SizedBox(height: 20),
              CustomInputField(
                controller: controller.phoneController,
                label: "Phone",
                inputType: TextInputType.phone,
                validator: Validators.validatePhone,
              ),
              const SizedBox(height: 20),
              CustomInputField(
                controller: controller.emailController,
                label: "Email",
                inputType: TextInputType.emailAddress,
                validator: Validators.validateEmail,
              ),
              const SizedBox(height: 20),
              CustomInputField(
                controller: controller.passwordController,
                label: "Password",
                inputType: TextInputType.text,
                isObscure: true,
                validator: Validators.validatePassword,
              ),
              const SizedBox(height: 30),
              Obx(() => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.addUser();
                  }
                },
                child: const Text("Create"),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

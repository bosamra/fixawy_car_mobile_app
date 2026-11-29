import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final identifierController = TextEditingController();
  final passwordController = TextEditingController();
  final RxBool obscurePassword = true.obs;

  void togglePassword() => obscurePassword.toggle();

  void login() {
    // TODO: API
  }

  @override
  void onClose() {
    identifierController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

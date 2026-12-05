import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/helpers/network/api_const.dart';
import '../../../core/helpers/network/network_helper.dart';
import '../../../core/helpers/session_helper.dart';
import '../../home/home_page.dart';
import '../model/login_model.dart';

class LoginController extends GetxController {
  final identifierController = TextEditingController();
  final passwordController = TextEditingController();
  final RxBool obscurePassword = true.obs;
  bool isLoading = false;

  void togglePassword() => obscurePassword.toggle();

  Future<void> login() async {
    final email = identifierController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showError('Please enter your email and password');
      return;
    }

    if (isLoading) return;
    isLoading = true;
    update();

    try {
      final response = await NetworkHelper.postData(
        path: ApiConst.login,
        body: {'email': email, 'password': password},
      );
      final responseData = response.data;
      if (responseData is! Map<String, dynamic>) {
        _showError('Something went wrong, please try again');
      } else {
        final loginModel = LoginModel.fromJson(responseData);
        final token = loginModel.data?.token;
        if (loginModel.statusCode == 200 && token != null && token.isNotEmpty) {
          await SessionHelper.saveToken(token);
          isLoading = false;
          update();
          Get.offAll(() => const HomePage());
          return;
        }
        _showError(loginModel.message);
      }
    } on DioException catch (error) {
      final responseData = error.response?.data;
      if (responseData is Map<String, dynamic>) {
        _showError(LoginModel.fromJson(responseData).message);
      } else {
        _showError('Something went wrong, please try again');
      }
    } on Exception {
      _showError('Something went wrong, please try again');
    }

    isLoading = false;
    update();
  }

  void _showError(String? message) {
    Get.snackbar(
      'Error',
      message == null || message.isEmpty ? 'Login failed' : message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    identifierController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/helpers/session_helper.dart';
import '../login/view/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _logout() async {
    await SessionHelper.clear();
    Get.offAll(() => const LoginPage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: const SizedBox.shrink(),
    );
  }
}

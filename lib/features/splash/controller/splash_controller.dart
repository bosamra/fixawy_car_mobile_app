import 'dart:async';

import 'package:get/get.dart';

import '../../login/view/login_page.dart';
import '../../onboarding/view/onboarding_page.dart';
import '../../onboarding/controller/onboarding_controller.dart';

class SplashController extends GetxController {
  static const Duration splashDuration = Duration(milliseconds: 3500);

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(
      splashDuration,
      () => Get.off(
        () => OnboardingPage(
          onFinished: () {
            Get.delete<OnboardingController>();
            Get.offAll(() => const LoginPage());
          },
        ),
      ),
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

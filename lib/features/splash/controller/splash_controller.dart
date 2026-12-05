import 'dart:async';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/helpers/session_helper.dart';
import '../../home/home_page.dart';
import '../../login/view/login_page.dart';
import '../../onboarding/view/onboarding_page.dart';

class SplashController extends GetxController {
  static const Duration splashDuration = Duration(milliseconds: 3500);
  static const String onboardingSeenKey = 'onboarding_seen';

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(splashDuration, () => _goNext());
  }

  Future<void> _goNext() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool(onboardingSeenKey) ?? false;

    if (!seen) {
      Get.off(() => OnboardingPage(onFinished: () => _finishOnboarding()));
      return;
    }

    // المستخدم عمل Login قبل كده؟ يدخل الـ Home علطول
    final token = await SessionHelper.getToken();
    if (token != null && token.isNotEmpty) {
      Get.off(() => const HomePage());
    } else {
      Get.off(() => const LoginPage());
    }
  }

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(onboardingSeenKey, true);
    Get.offAll(() => const LoginPage());
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

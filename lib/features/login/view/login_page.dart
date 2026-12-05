import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/const/colors.dart';
import '../../../core/const/image_paths.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/outline_btn.dart';
import '../../../core/widgets/primary_btn.dart';
import '../../../core/widgets/safe_asset_image.dart';
import '../controller/login_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      init: LoginController(),
      builder: (c) => Scaffold(
        backgroundColor: MyColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Center(child: _Logo()),
                const SizedBox(height: 20),
                Center(
                  child: const Text(
                    'Welcome',
                    style: TextStyle(
                      color: MyColors.textDark,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: const Text(
                    'Sign in to continue',
                    style: TextStyle(color: MyColors.textGray, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 24),
                AppTextField(
                  controller: c.identifierController,
                  hint: 'Email',
                  icon: Icons.person_outline,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                Obx(
                  () => AppTextField(
                    controller: c.passwordController,
                    hint: 'Password',
                    icon: Icons.lock_outline,
                    obscure: c.obscurePassword.value,
                    suffix: IconButton(
                      icon: Icon(
                        c.obscurePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: MyColors.textGray,
                        size: 20,
                      ),
                      onPressed: c.togglePassword,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(color: MyColors.dotActive, fontSize: 13),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                PrimaryBtn.navyBtn(
                  c.isLoading ? 'Signing in...' : 'Login',
                  onTap: c.isLoading ? null : c.login,
                ),
                const SizedBox(height: 20),
                Row(
                  children: const [
                    Expanded(child: Divider(color: MyColors.inputBorder)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'or',
                        style: TextStyle(
                          color: MyColors.textGray,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: MyColors.inputBorder)),
                  ],
                ),
                const SizedBox(height: 20),
                OutlineBtn('Create New Account', onTap: () {}),
                const SizedBox(height: 24),
                const Center(
                  child: Column(
                    children: [
                      Text(
                        'By continuing, you agree to our',
                        style: TextStyle(
                          color: MyColors.textGray,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Terms of Service and Privacy Policy',
                        style: TextStyle(
                          color: MyColors.dotActive,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: MyColors.accentYellow.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: MyColors.navy.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: const SafeAssetImage(
          path: loginImage4,
          fallbackIcon: Icons.car_repair,
          iconColor: MyColors.navy,
          fallbackBackground: Colors.white,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

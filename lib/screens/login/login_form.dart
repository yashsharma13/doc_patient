import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import '../../controllers/login_controller.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); // get current theme
    return Consumer<LoginController>(
      builder: (context, controller, _) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                CustomTextField(
                  controller: controller.emailController,
                  label: 'Email',
                  hintText: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: controller.passwordController,
                  label: 'Password',
                  hintText: 'Enter your password',
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Login',
                  onPressed: () => controller.login(context),
                  isLoading: controller.isLoading,
                  backgroundColor: controller.isFormValid
                      ? theme
                            .primaryColor // use theme color
                      : Colors.grey, // or use AppColors if you want
                  textColor:
                      AppColors.buttonTextColor, // consistent button text color
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

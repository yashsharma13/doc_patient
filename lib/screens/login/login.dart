import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wellbeing_doctor/routes/app_routes.dart';
// import 'package:wellbeing_doctor/screens/login/bottom_signup.dart';
import 'package:wellbeing_doctor/screens/login/login_header.dart';
import 'package:wellbeing_doctor/screens/login/social_login.dart';
import 'package:wellbeing_doctor/widgets/bottom_signup.dart';
import '../../controllers/login_controller.dart';
import 'login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final controller = LoginController();
        controller.emailController.addListener(controller.validateForm);
        controller.passwordController.addListener(controller.validateForm);
        return controller;
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                LoginHeader(), // U-shape header + welcome text
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: LoginForm(),
                ),
                SizedBox(height: 20),
                SocialLogin(), // Social icons + or divider
                SizedBox(height: 30),
                BottomRedirect(
                  message: "Don't have an account? ",
                  actionText: "Sign Up",
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.roleSelection);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'package:wellbeing_doctor/routes/app_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterSplash();
  }

  Future<void> _navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 2)); // Splash time

    final prefs = await SharedPreferences.getInstance();
    bool isOnboardingSeen = prefs.getBool('isOnboardingSeen') ?? false;
    bool isRegistered = prefs.getBool('isRegistered') ?? false;

    if (isRegistered) {
      // Agar registered hai -> Direct Login
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } else if (isOnboardingSeen) {
      // Agar onboarding dekh chuka hai -> Direct Role Selection / Registration
      Navigator.pushReplacementNamed(context, AppRoutes.roleSelection);
    } else {
      // First time -> Onboarding start
      Navigator.pushReplacementNamed(context, AppRoutes.coordinateAppointment);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: SvgPicture.asset(
          'assets/images/neurology.svg',
          width: 100,
          height: 100,
          color: AppColors.buttonTextColor,
        ),
      ),
    );
  }
}

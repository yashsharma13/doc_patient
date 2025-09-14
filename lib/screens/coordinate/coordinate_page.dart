import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'package:wellbeing_doctor/widgets/onboarding_page.dart';
import 'package:wellbeing_doctor/screens/tracking/trackearning_page.dart';

class CoordinateAppointmentPage extends StatefulWidget {
  const CoordinateAppointmentPage({super.key});

  @override
  State<CoordinateAppointmentPage> createState() =>
      _CoordinateAppointmentPageState();
}

class _CoordinateAppointmentPageState extends State<CoordinateAppointmentPage> {
  @override
  void initState() {
    super.initState();
    // Auto navigate after 3 seconds with fade transition
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _navigateWithFade();
      }
    });
  }

  void _navigateWithFade() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            TrackEarningPage(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get current theme brightness
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return OnboardingPage(
      imagePath: 'assets/images/calender.svg',
      title: 'Coordinate\nAppointments',
      subtitle:
          'Efficiently manage your schedule and stay on top of patient appointments seamlessly.',
      buttonText: 'Continue',
      onPressed: _navigateWithFade,
      containerColor: isDark
          ? AppColors.onboardingContainerDark
          : AppColors.onboardingContainerLight, // dynamic color
    );
  }
}

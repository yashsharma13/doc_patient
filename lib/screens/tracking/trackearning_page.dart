import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'package:wellbeing_doctor/widgets/onboarding_page.dart';
import 'package:wellbeing_doctor/screens/stay_connected/stay_connected.dart'; // Import next page

class TrackEarningPage extends StatefulWidget {
  const TrackEarningPage({super.key});

  @override
  State<TrackEarningPage> createState() => _TrackEarningPageState();
}

class _TrackEarningPageState extends State<TrackEarningPage> {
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
            const StayConnected(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Detect if dark mode is active
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OnboardingPage(
      imagePath: 'assets/images/onboarding_2.svg',
      title: 'Track\nEarnings',
      subtitle:
          'Monitor your income from patient appointments effortlessly and stay financially updated.',
      buttonText: 'Continue',
      onPressed: _navigateWithFade,
      containerColor: isDark
          ? AppColors.onboardingContainerDark
          : AppColors.onboardingContainerLight, // Dynamic container color
    );
  }
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'package:wellbeing_doctor/routes/app_routes.dart';
import 'package:wellbeing_doctor/widgets/custom_button.dart';
import 'package:wellbeing_doctor/widgets/onboarding_page.dart';

class StayConnected extends StatelessWidget {
  const StayConnected({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OnboardingPage(
      imagePath: 'assets/images/onboarding_3.svg',
      title: 'Stay\nConnected',
      subtitle:
          'Connect with patients anytime through secure messaging and video calls',
      buttonText: 'Get Started',
      containerColor: isDark
          ? AppColors.onboardingContainerDark
          : AppColors.onboardingContainerLight, // Dynamic container color
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent, // important for rounded corners
          builder: (BuildContext context) {
            final isDarkSheet = Theme.of(context).brightness == Brightness.dark;
            final sheetBgColor = isDarkSheet ? Colors.grey[850] : Colors.white;

            return Container(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              decoration: BoxDecoration(
                color: sheetBgColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(25.0),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomButton(
                    text: 'Continue with Google',
                    icon: Image.asset('assets/images/google.png', height: 20),
                    backgroundColor: isDarkSheet
                        ? Colors.grey[700]
                        : Colors.white,
                    textColor: isDarkSheet ? Colors.white : Colors.black,
                    // onPressed: () {
                    //   Navigator.pushNamed(context, AppRoutes.roleSelection);
                    // },
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool(
                        'isOnboardingSeen',
                        true,
                      ); // 👈 Save onboarding seen
                      Navigator.pushNamed(context, AppRoutes.roleSelection);
                    },
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    text: 'Continue with Apple',
                    icon: const Icon(Icons.apple),
                    backgroundColor: isDarkSheet
                        ? Colors.grey[700]
                        : Colors.white,
                    textColor: isDarkSheet ? Colors.white : Colors.black,
                    onPressed: () {
                      // Handle Apple sign-in
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

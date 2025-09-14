import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'custom_button.dart';

class OnboardingPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String buttonText;
  final Color? containerColor; // optional, theme fallback
  final VoidCallback onPressed;

  const OnboardingPage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    this.containerColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Default container color based on theme if not provided
    final bgColor =
        containerColor ??
        (isDark
            ? AppColors.onboardingContainerDark
            : AppColors.onboardingContainerLight);

    // Text colors based on theme
    final titleColor = isDark ? Colors.white : Colors.black;
    final subtitleColor = isDark ? Colors.white70 : Colors.black87;
    final buttonTextColor = isDark ? Colors.white : Colors.white;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // SVG Image Container
              Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    imagePath,
                    height: 100,
                    color: isDark
                        ? Colors.white
                        : null, // optional tint for dark mode
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Title
              Text(
                title,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontFamily: 'MontserratAlternates',
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                ),
              ),

              const SizedBox(height: 16),

              // Subtitle
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  color: subtitleColor.withOpacity(0.7),
                  fontFamily: 'WorkSans-Regular',
                ),
              ),

              const Spacer(),

              // Button
              CustomButton(
                text: buttonText,
                onPressed: onPressed,
                textColor: buttonTextColor,
                backgroundColor: AppColors.primaryColor,
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

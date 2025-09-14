import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/custom_button.dart';

class VerificationUnderway extends StatefulWidget {
  const VerificationUnderway({super.key});

  @override
  State<VerificationUnderway> createState() => _VerificationUnderwayState();
}

class _VerificationUnderwayState extends State<VerificationUnderway> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.gradientTop, AppColors.gradientBottom],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Spacer(flex: 3),

                Column(
                  children: const [
                    Text(
                      'Verification Underway',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'MontserratAlternates',
                        color: AppColors.titleColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Hey John 🎉, your documents and profile are currently being reviewed. We will notify you once the verification process is complete.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'WorkSans',
                        color: AppColors.subtitleColor,
                      ),
                    ),
                  ],
                ),

                const Spacer(flex: 3),

                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: CustomButton(
                    text: 'Got it',
                    textColor: AppColors.buttonTextColor,
                    onPressed: () {
                      // Perform action
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

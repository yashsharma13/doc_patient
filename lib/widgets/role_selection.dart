import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'package:wellbeing_doctor/routes/app_routes.dart';
import 'package:wellbeing_doctor/widgets/custom_button.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String selectedRole = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 120),

            // Top image
            SizedBox(
              height: 200,
              child: Image.asset(
                'assets/images/medical.jpg',
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // Title
            Text(
              'Choose your role',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontFamily: 'WorkSans',
                color: isDark ? Colors.white : AppColors.titleColor,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 10,
              ),
              child: Text(
                'Select Doctor if you want to provide treatment,\nor Patient if you want to take treatment.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? Colors.white70
                      : AppColors.subtitleColor.withOpacity(0.7),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Role options
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildRoleOption(
                  context: context,
                  role: 'Doctor',
                  icon: Icons.medical_services,
                  selected: selectedRole == 'Doctor',
                  onTap: () {
                    setState(() => selectedRole = 'Doctor');
                  },
                  selectedColor: isDark
                      ? AppColors.onboardingContainerDark
                      : AppColors.onboardingContainerLight,
                  borderColor: theme.colorScheme.secondary,
                ),
                _buildRoleOption(
                  context: context,
                  role: 'Patient',
                  icon: Icons.person,
                  selected: selectedRole == 'Patient',
                  onTap: () {
                    setState(() => selectedRole = 'Patient');
                  },
                  selectedColor: isDark
                      ? AppColors.onboardingContainerDark
                      : AppColors.onboardingContainerLight,
                  borderColor: theme.colorScheme.primary,
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Get Started button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: CustomButton(
                text: 'Get Started',
                onPressed: selectedRole.isEmpty
                    ? null
                    : () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.personalInformation,
                          arguments: selectedRole,
                        );
                      },
                backgroundColor: selectedRole.isEmpty
                    ? theme.disabledColor
                    : theme.primaryColor,
                textColor: AppColors.buttonTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleOption({
    required BuildContext context,
    required String role,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
    required Color selectedColor,
    required Color borderColor,
  }) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? selectedColor : theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? borderColor : theme.dividerColor,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 50, color: isDark ? Colors.white : Colors.black87),
            const SizedBox(height: 10),
            Text(
              role,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

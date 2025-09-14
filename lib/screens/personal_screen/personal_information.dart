import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellbeing_doctor/screens/login/login.dart';
import 'package:wellbeing_doctor/services/notification_service.dart';
import 'package:wellbeing_doctor/utils/validators.dart';
import 'package:wellbeing_doctor/widgets/bottom_signup.dart';
import 'package:wellbeing_doctor/widgets/country_picker.dart';
import 'package:wellbeing_doctor/widgets/page_header.dart';
import '../../../controllers/personal_info_controller.dart';
import '../../../services/personal_info_service.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_date_picker.dart';
import '../../../widgets/custom_dropdown.dart';
import '../../../widgets/custom_text_field.dart';

class PersonalInformationPage extends StatefulWidget {
  final String role;
  const PersonalInformationPage({super.key, required this.role});

  @override
  State<PersonalInformationPage> createState() =>
      _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  List<String> specializationList = [
    'Cardiologist',
    'Dermatologist',
    'Neurologist',
    'Pediatrician',
    'Psychiatrist',
    'Orthopedic Surgeon',
    'Gynecologist',
    'Oncologist',
    'Dentistry',
    'ENT Specialist',
    'Radiologist',
    'General Physician',
    'Urologist',
  ];

  final _formKey = GlobalKey<FormState>();
  final controller = PersonalInfoController();
  bool isLoading = false;

  List<String> genderList = ['Male', 'Female', 'Other'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: controller.selectedDate ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        controller.selectedDate = picked;
      });
    }
  }

  Future<void> _handleSubmit() async {
    final isDoctor = widget.role == 'Doctor';
    if (_formKey.currentState!.validate() &&
        controller.isFormComplete(isDoctor: isDoctor)) {
      setState(() => isLoading = true);

      // 👇 ab role direct yahan se bhej do
      final model = controller.getFormData(
        isDoctor: isDoctor,
        role: widget.role,
      );
      try {
        final response = await PersonalInfoService.sendData(model);

        if (!mounted) return;

        // 👇 Save registered flag
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isRegistered', true);

        // 🔔 Instant Registration Success Notification
        await NotificationService.showRegistrationSuccessNotification();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response["message"] ?? "Success")),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      } finally {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // final formComplete = controller.isFormComplete();
    final isDoctor = widget.role == 'Doctor'; // 👈 Determine role
    final formComplete = controller.isFormComplete(isDoctor: isDoctor);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const PageHeader(
                  title: 'Personal\nInformation',
                  subtitle:
                      'Your information will be shared with our Medical Expert team.',
                ),

                CustomTextField(
                  controller: controller.nameController,
                  label: "Full Name",
                  hintText: "Enter your full name",
                ),
                const SizedBox(height: 16),

                CustomDropdown(
                  label: "Gender",
                  value: controller.selectedGender,
                  items: genderList,
                  onChanged: (val) =>
                      setState(() => controller.selectedGender = val),
                ),
                const SizedBox(height: 16),

                CustomDatePicker(
                  label: "Date of Birth",
                  selectedDate: controller.selectedDate,
                  onTap: _pickDate,
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  controller: controller.emailController,
                  label: "Email",
                  hintText: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: controller.passwordController,
                  label: "Password",
                  hintText: "Set your password",
                  obscureText: true,
                  validator: Validators.validatePassword,
                ),
                const SizedBox(height: 16),

                CountryPickerField(
                  label: 'Country',
                  selectedCountry: controller.selectedCountry,
                  onSelect: (country) {
                    setState(() {
                      controller.selectedCountry = country;
                    });
                  },
                ),
                if (widget.role == 'Doctor') ...[
                  const SizedBox(height: 16),

                  CustomDropdown(
                    label: "Specialization",
                    value: controller.selectedSpecialization,
                    items: specializationList,
                    onChanged: (val) {
                      setState(() {
                        controller.selectedSpecialization = val;
                      });
                    },
                  ),
                ],

                const SizedBox(height: 70),

                CustomButton(
                  text: 'Continue',
                  onPressed: formComplete ? _handleSubmit : () {},
                  isLoading: isLoading,
                  backgroundColor: formComplete
                      ? Colors.red
                      : Colors.grey.shade300,
                  textColor: Colors.white,
                ),
                const SizedBox(height: 5),
                BottomRedirect(
                  message: "Already have an account? ",
                  actionText: "Login",
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

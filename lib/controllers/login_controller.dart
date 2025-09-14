import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellbeing_doctor/services/auth_service.dart';
import 'package:wellbeing_doctor/services/auth_storage.dart';
import '../screens/professional_speciality/professional_speciality.dart';
import '../screens/doctor/doctor_dashboard/doctor_dashboard.dart';

class LoginController extends ChangeNotifier {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final pageController = PageController(); // ✅ add this
  int currentPage = 0; // ✅ add this

  bool isLoading = false;
  bool isFormValid = false;

  LoginController() {
    pageController.addListener(() {
      final page = pageController.page?.round() ?? 0;
      if (currentPage != page) {
        currentPage = page;
        notifyListeners();
      }
    });
  }
  void validateForm() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    isFormValid = email.isNotEmpty && password.isNotEmpty;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    isLoading = true;
    notifyListeners();

    try {
      final response = await AuthService.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      final user = response["user"];
      final role = user["role"];
      final token = response["token"]; // 👈 backend se token

      if (token == null) throw Exception("No token received");

      // 🔹 Save token using AuthStorage (mobile & web safe)
      await AuthStorage.saveToken(token);

      // ✅ check token
      final checkToken = await AuthStorage.getToken();
      print("Token after saving: $checkToken");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response["message"] ?? "Login Successful!")),
      );

      if (role == "Patient") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ProfessionalSpeciality()),
        );
      } else if (role == "Doctor") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DoctorDashboardPage(
              doctorName: user["name"],
              specialization: user["specialization"],
              country: user["country"],
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Failed: $e")));
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    pageController.dispose();
    super.dispose();
  }
}

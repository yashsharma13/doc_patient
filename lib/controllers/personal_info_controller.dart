import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import '../models/personal_info_model.dart';

class PersonalInfoController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? selectedGender;
  Country? selectedCountry;
  DateTime? selectedDate;
  String? selectedSpecialization;

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  bool isFormComplete({required bool isDoctor}) {
    final baseValid =
        nameController.text.trim().isNotEmpty &&
        emailController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty &&
        selectedGender != null &&
        selectedDate != null &&
        selectedCountry != null;

    if (isDoctor) {
      return baseValid && selectedSpecialization?.trim().isNotEmpty == true;
    } else {
      return baseValid;
    }
  }

  PersonalInfoModel getFormData({
    required bool isDoctor,
    required String role, // 👈 yeh add karo
  }) {
    return PersonalInfoModel(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      gender: selectedGender!,
      dob: selectedDate!,
      country: selectedCountry!.name,
      password: passwordController.text.trim(),
      specialization: isDoctor ? selectedSpecialization?.trim() : null,
      role: role, // 👈 abhi yahi set hoga
    );
  }

  void clearForm() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    selectedGender = null;
    selectedDate = null;
    selectedCountry = null;
    selectedSpecialization = null;
  }
}

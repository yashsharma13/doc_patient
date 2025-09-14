import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wellbeing_doctor/models/doctor_model.dart';
import 'package:wellbeing_doctor/services/doctor_profile_service.dart';

class DoctorController extends ChangeNotifier {
  final degreeController = TextEditingController();
  final experienceController = TextEditingController();
  final feeController = TextEditingController();

  Doctor? doctor;
  bool isLoading = false;

  File? pickedImage; // Mobile
  Uint8List? pickedImageBytes; // Web
  final ImagePicker _picker = ImagePicker();

  /// Getter for showing image in UI
  ImageProvider? get imageProvider {
    if (pickedImage != null) return FileImage(pickedImage!);
    if (pickedImageBytes != null) return MemoryImage(pickedImageBytes!);
    if (doctor?.image != null) return NetworkImage(doctor!.image);
    return null;
  }

  /// Load profile from backend
  Future<void> loadProfile() async {
    isLoading = true;
    notifyListeners();

    try {
      doctor = await DoctorProfileService.fetchProfile();
      if (doctor != null) {
        degreeController.text = doctor!.degree;
        experienceController.text = doctor!.experience.toString();
        feeController.text = doctor!.fee.toString();
      } else {
        degreeController.clear();
        experienceController.clear();
        feeController.clear();
      }
    } catch (e) {
      debugPrint("Error loading profile: $e");
      degreeController.clear();
      experienceController.clear();
      feeController.clear();
    }

    isLoading = false;
    notifyListeners();
  }

  /// Pick image from gallery
  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        if (kIsWeb) {
          pickedImageBytes = await image.readAsBytes();
          pickedImage = null; // Web doesn't use File
        } else {
          pickedImage = File(image.path);
          pickedImageBytes = null; // Mobile doesn't use bytes
        }
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  /// Submit profile data + image
  Future<String> submitProfile() async {
    try {
      isLoading = true;
      notifyListeners();

      final res = await DoctorProfileService.submitProfile(
        {
          "degree": degreeController.text,
          "experience": experienceController.text,
          "fee": feeController.text,
        },
        profileImageFile: pickedImage,
        profileImageBytes: pickedImageBytes,
      );

      isLoading = false;
      notifyListeners();

      return res["message"] ?? "Something went wrong";
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return "Error: $e";
    }
  }
}

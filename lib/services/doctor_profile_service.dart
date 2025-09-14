import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellbeing_doctor/models/doctor_model.dart';
import 'package:wellbeing_doctor/services/api.dart';

class DoctorProfileService {
  // static const String baseUrl = "http://localhost:5000/api/doctor";

  // static const String baseUrl = "http://192.168.1.75:5000/api/doctor";

  /// 🟢 Fetch doctor profile
  static Future<Doctor?> fetchProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    if (token == null) return null;

    final res = await http.get(
      Uri.parse("$baseUrl/api/doctor/profile"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (res.statusCode == 200) {
      return Doctor.fromJson(jsonDecode(res.body));
    } else if (res.statusCode == 404) {
      // Profile not created yet
      return null;
    } else {
      throw Exception("Failed to load profile: ${res.body}");
    }
  }

  /// 🟢 Submit profile with optional image (mobile/web)
  static Future<Map<String, dynamic>> submitProfile(
    Map<String, String> fields, {
    File? profileImageFile,
    Uint8List? profileImageBytes,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    if (token == null) throw Exception("User not logged in");

    var request = http.MultipartRequest(
      "POST",
      Uri.parse("$baseUrl/api/doctor/complete-profile"),
    );

    // Authorization header
    request.headers["Authorization"] = "Bearer $token";

    // Add text fields
    fields.forEach((key, value) {
      request.fields[key] = value;
    });

    // Add image if available
    if (profileImageFile != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "profileImage",
          profileImageFile.path,
        ),
      );
    } else if (profileImageBytes != null) {
      request.files.add(
        http.MultipartFile.fromBytes(
          "profileImage",
          profileImageBytes,
          filename: "profile.jpg",
        ),
      );
    }

    final streamedResponse = await request.send();
    final responseString = await streamedResponse.stream.bytesToString();

    return jsonDecode(responseString);
  }
}

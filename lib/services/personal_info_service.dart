import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:wellbeing_doctor/services/api.dart';
import '../models/personal_info_model.dart';

class PersonalInfoService {
  // static const String baseUrl = "http://192.168.1.75:5000/api/auth/register";

  static Future<Map<String, dynamic>> sendData(PersonalInfoModel model) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/register'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(model.toJson()),
      );

      log("Request Body: ${model.toJson()}");
      log("Response: ${response.statusCode} ${response.body}");

      if (response.statusCode == 201) {
        return jsonDecode(
          response.body,
        ); // {"message":"User registered successfully"}
      } else {
        throw Exception(jsonDecode(response.body)["message"] ?? "Error");
      }
    } catch (e) {
      log("Error in sendData: $e");
      rethrow;
    }
  }
}

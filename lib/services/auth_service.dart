import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:wellbeing_doctor/services/api.dart';

class AuthService {
  // static const String baseUrl = "http://192.168.1.75:5000/api/auth";

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/api/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body); // {message, role, token}
    } else {
      throw Exception(jsonDecode(response.body)["message"] ?? "Login failed");
    }
  }
}

// lib/services/appointment_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:wellbeing_doctor/services/api.dart';
import 'package:wellbeing_doctor/services/auth_storage.dart';

class AppointmentService {
  static Future<Map<String, dynamic>> createAppointment({
    required String doctorId,
    required DateTime date,
    required String time,
    required String consultationType,
  }) async {
    final token = await AuthStorage.getToken();
    if (token == null) throw Exception("Not logged in");

    final uri = Uri.parse('$baseUrl/api/appointments');
    final res = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'doctorId': doctorId,
        'date': date.toLocal().toIso8601String(),
        'time': time,
        'consultationType': consultationType,
      }),
    );

    final data = jsonDecode(res.body);
    if (res.statusCode == 201) return data; // { appointment: {...} }
    throw Exception(data['message'] ?? 'Failed to create appointment');
  }

  static Future<List<dynamic>> myAppointments() async {
    final token = await AuthStorage.getToken();
    if (token == null) throw Exception("Not logged in");

    final uri = Uri.parse('$baseUrl/api/appointments/mine');
    final res = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    final data = jsonDecode(res.body);
    if (res.statusCode == 200) return data;
    throw Exception(data['message'] ?? 'Failed to fetch appointments');
  }
}

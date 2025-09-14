// lib/services/auth_storage.dart
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthStorage {
  static const _storage = FlutterSecureStorage();

  static Future<void> saveToken(String token) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      print("Token saved in Web SharedPreferences: $token"); // ✅ print
    } else {
      await _storage.write(key: 'token', value: token);
      print("Token saved in SecureStorage (mobile): $token"); // ✅ print
    }
  }

  static Future<String?> getToken() async {
    String? token;
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      token = prefs.getString('token');
      print("Token retrieved from Web SharedPreferences: $token"); // ✅ print
    } else {
      token = await _storage.read(key: 'token');
      print("Token retrieved from SecureStorage (mobile): $token"); // ✅ print
    }
    return token;
  }

  static Future<void> clear() async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      print("Token cleared from Web SharedPreferences"); // ✅ print
    } else {
      await _storage.delete(key: 'token');
      print("Token cleared from SecureStorage (mobile)"); // ✅ print
    }
  }
}

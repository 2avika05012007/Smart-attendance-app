import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const baseUrl = "http://YOUR_LAPTOP_IP:8080";

  static Future<String?> login(String username, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": username,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      String token = data["token"];
      String role = data["role"];

      // 💾 Save token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", token);

      return role;
    }

    return null;
  }
}

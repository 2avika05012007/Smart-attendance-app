import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

class ApiService {
  // 🔥 Replace with your laptop IP (same WiFi)
  static const String baseUrl = "http://10.12.34.78:8080";

  // =========================
  // 🔹 START SESSION (Teacher)
  // =========================
  static Future<String> startSession(
      String sessionId, double lat, double lng) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/api/start"),
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {
          "sessionId": sessionId,
          "lat": lat.toString(),
          "lng": lng.toString(),
        },
      );

      if (response.statusCode == 200) {
        return "✅ Session started";
      } else {
        return "❌ Failed: ${response.body}";
      }
    } catch (e) {
      return "❌ Server error";
    }
  }

  // =========================
  // 🔹 GET QR (Dynamic)
  // =========================
  static Future<String> getQR(String sessionId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/api/qr?sessionId=$sessionId"),
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        return "❌ Error: ${response.statusCode}";
      }
    } catch (e) {
      return "❌ Error fetching QR";
    }
  }

  // =========================
  // 🔹 MARK ATTENDANCE (Student)
  // =========================
  static Future<String> markAttendanceWithLocation(
      String sessionId, String qrData) async {
    try {
      // 🔹 Permission check
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        return "❌ Location permission denied";
      }

      if (permission == LocationPermission.deniedForever) {
        return "❌ Enable location from Settings";
      }

      // 🔹 Get location (UPDATED API - NO DEPRECATED WARNING)
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      // 🔹 API call
      final response = await http.post(
        Uri.parse("$baseUrl/api/mark"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "sessionId": sessionId,
          "qrData": qrData,
          "latitude": position.latitude,
          "longitude": position.longitude,
        }),
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        return "❌ Failed: ${response.body}";
      }
    } catch (e) {
      return "❌ Error marking attendance";
    }
  }
}

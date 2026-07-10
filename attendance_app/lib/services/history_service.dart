import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryService {
  static const String key = "attendance_history";

  // Save record
  static Future<void> addRecord(String qrData) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> list = prefs.getStringList(key) ?? [];

    Map<String, dynamic> record = {
      "data": qrData,
      "time": DateTime.now().toString(),
    };

    list.add(jsonEncode(record));

    await prefs.setStringList(key, list);
  }

  // Get records
  static Future<List<Map<String, dynamic>>> getRecords() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> list = prefs.getStringList(key) ?? [];

    return list
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList()
        .reversed
        .toList();
  }
}

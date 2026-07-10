import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  String status = "No action yet";

  final TextEditingController sessionController = TextEditingController();

  Future<void> startSession() async {
    String sessionId = sessionController.text;

    if (sessionId.isEmpty) {
      setState(() => status = "Enter session ID");
      return;
    }

    // Example fixed location (campus)
    double lat = 28.6139;
    double lng = 77.2090;

    final response = await ApiService.startSession(sessionId, lat, lng);

    setState(() {
      status = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: const Color.fromARGB(255, 235, 174, 194),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Admin Panel",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: sessionController,
              decoration: const InputDecoration(
                labelText: "Enter Session ID",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 244, 167, 193),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: startSession,
              child: const Text("Start Session"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 191, 154, 223),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/history');
              },
              child: const Text("View Attendance History"),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  status,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

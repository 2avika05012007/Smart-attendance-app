import 'package:flutter/material.dart';
import '../main.dart';
import 'qr_screen.dart';

class TeacherScreen extends StatefulWidget {
  final String name;

  const TeacherScreen({super.key, required this.name});

  @override
  State<TeacherScreen> createState() => _TeacherScreenState();
}

class _TeacherScreenState extends State<TeacherScreen> {
  final TextEditingController sessionController = TextEditingController();

  @override
  void dispose() {
    sessionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 233, 211, 238),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 240, 196, 245),
          foregroundColor: Colors.black,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Teacher Dashboard📚"),

          // 🔙 BACK BUTTON ADDED
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "Welcome Teacher: ${widget.name}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // 📌 Session ID Input
              TextField(
                controller: sessionController,
                decoration: const InputDecoration(
                  labelText: "Enter Session ID",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // 🚀 START SESSION
              ElevatedButton(
                onPressed: () {
                  String sessionId = sessionController.text.trim();

                  if (sessionId.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter Session ID")),
                    );
                    return;
                  }

                  // ✅ Save globally
                  AppState.sessionId = sessionId;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Session Started: $sessionId")),
                  );
                },
                child: const Text("Start Session"),
              ),

              const SizedBox(height: 20),

              // 📲 SHOW QR
              ElevatedButton(
                onPressed: () {
                  if (AppState.sessionId.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Start session first")),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QRScreen(),
                    ),
                  );
                },
                child: const Text("Show QR"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

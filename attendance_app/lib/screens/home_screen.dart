import 'package:flutter/material.dart';
import 'scan_screen.dart';
import 'history_screen.dart';
import 'login_screen.dart'; // ✅ ADD THIS

class HomeScreen extends StatefulWidget {
  final String name;

  const HomeScreen({Key? key, required this.name}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String result = "No Attendance Marked 🚫";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Authentimark 🎀"),

        // ✅ LOGOUT BUTTON (Correct replacement for back button)
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome ${widget.name}",
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            const Text(
              "Authentimark 🎀",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // 📊 Result Card
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  result,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 📱 Scan QR & Mark Attendance
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFCE93D8),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () async {
                final response = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ScanScreen(),
                  ),
                );

                if (response != null) {
                  setState(() {
                    result = response;
                  });
                }
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text("Scan & Mark Attendance ↳"),
            ),

            const SizedBox(height: 15),

            // 📊 Attendance History
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB39DDB),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HistoryScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.history),
              label: const Text("See Attendance History 🦄"),
            ),
          ],
        ),
      ),
    );
  }
}

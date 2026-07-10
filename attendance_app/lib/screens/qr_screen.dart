import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/api_service.dart';
import '../main.dart'; // AppState

class QRScreen extends StatefulWidget {
  const QRScreen({Key? key}) : super(key: key);

  @override
  State<QRScreen> createState() => _QRScreenState();
}

class _QRScreenState extends State<QRScreen> {
  String qrData = "Loading...";
  bool isError = false;

  Timer? timer;

  @override
  void initState() {
    super.initState();
    fetchQR();

    // 🔁 Auto refresh QR every 5 sec
    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      fetchQR();
    });
  }

  Future<void> fetchQR() async {
    try {
      String sessionId = AppState.sessionId;

      // ❗ No session check
      if (sessionId.isEmpty) {
        setState(() {
          qrData = "No active session";
          isError = true;
        });
        return;
      }

      String data = await ApiService.getQR(sessionId);

      if (!mounted) return;

      setState(() {
        qrData = data;
        isError = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        qrData = "Error loading QR";
        isError = true;
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel(); // stop timer safely
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QR Generator"),
      ),
      body: Center(
        child: qrData == "Loading..."
            ? const CircularProgressIndicator()
            : isError
                ? Text(
                    qrData,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 231, 163, 236),
                      fontSize: 16,
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      QrImageView(
                        data: qrData,
                        size: 220,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Session: ${AppState.sessionId}",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
      ),
    );
  }
}

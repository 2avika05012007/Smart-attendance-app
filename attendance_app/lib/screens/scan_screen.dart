import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../services/api_service.dart';
import '../main.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  bool isScanning = true;

  Future<void> markAttendance(String qrData) async {
    try {
      String sessionId = AppState.sessionId;

      if (sessionId.isEmpty) {
        if (!mounted) return;
        Navigator.pop(context, "❌ No active session");
        return;
      }

      String response = await ApiService.markAttendanceWithLocation(
        sessionId,
        qrData,
      );

      if (!mounted) return;

      // ✅ Send result back to HomeScreen
      Navigator.pop(context, response);
    } catch (e) {
      if (!mounted) return;

      Navigator.pop(context, "❌ Error marking attendance");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR")),
      body: MobileScanner(
        onDetect: (barcodeCapture) {
          if (!isScanning) return;

          final barcode = barcodeCapture.barcodes.first;
          final String? qrData = barcode.rawValue;

          if (qrData != null) {
            setState(() {
              isScanning = false;
            });

            markAttendance(qrData);
          }
        },
      ),
    );
  }
}

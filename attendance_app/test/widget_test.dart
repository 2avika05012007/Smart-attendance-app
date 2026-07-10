import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:attendance_app/main.dart';

void main() {
  testWidgets('AttendanceScreen shows initial status', (
    WidgetTester tester,
  ) async {
    // Build our app
    await tester.pumpWidget(MyApp());

    // Verify initial text is displayed
    expect(find.text('Not Marked'), findsOneWidget);
    expect(find.text('Not Scanned'), findsOneWidget);
    expect(find.text('Not Checked'), findsOneWidget);

    // Verify button exists
    expect(find.text('Scan QR & Mark Attendance'), findsOneWidget);
  });
}

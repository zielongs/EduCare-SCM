// SIMULATED CR-01: verification test for the corrective change in
// lib/admin_replacement.dart (approve/reject must update request status).
// Run with: flutter test test/cr01_replacement_status_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:educare_app/admin_replacement.dart';

Future<void> _pumpScreen(WidgetTester tester) async {
  // Wide surface: test font renders each character as a square, so long
  // rows (e.g. "Requested Time: ...") need extra width to avoid overflow.
  tester.view.physicalSize = const Size(1600, 3200);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    const MaterialApp(home: AdminReplacementScreen()),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('CR-01: Approve moves request from Pending to History',
      (WidgetTester tester) async {
    await _pumpScreen(tester);

    // Before: one pending request with action buttons.
    expect(find.text('Pending (1)'), findsOneWidget);
    expect(find.text('Approve'), findsOneWidget);

    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    // After: pending is empty and buttons are gone.
    expect(find.text('Pending (0)'), findsOneWidget);
    expect(find.text('No pending requests'), findsOneWidget);
    expect(find.text('Approve'), findsNothing);

    // History now shows the Science request as Approved
    // (plus the existing Mathematics record = 2 "Approved" badges).
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('COMPLETED : Science'), findsOneWidget);
    expect(find.text('Approved'), findsNWidgets(2));

    // Let the SnackBar timer finish so no timers are pending.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('CR-01 regression: Reject records Rejected status',
      (WidgetTester tester) async {
    await _pumpScreen(tester);

    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();

    expect(find.text('Pending (0)'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('COMPLETED : Science'), findsOneWidget);
    // Existing Bahasa Melayu record + new Science record.
    expect(find.text('Rejected'), findsNWidgets(2));
    // Existing history records are unchanged.
    expect(find.text('COMPLETED : Mathematics'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}

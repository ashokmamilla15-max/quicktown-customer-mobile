import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quicktown_customer/main.dart';

// Minimal smoke test: verifies the app boots without throwing. Real
// widget/integration tests are added feature-by-feature starting
// Phase 3, per the project's mandatory-coverage list.
void main() {
  testWidgets('QuickTownApp boots and shows placeholder scaffold', (tester) async {
    await tester.pumpWidget(const QuickTownApp());
    expect(find.byType(Scaffold), findsOneWidget);
  });
}

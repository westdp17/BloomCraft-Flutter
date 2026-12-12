import 'package:flutter_test/flutter_test.dart';
import 'package:delapasiom_bloomcraft/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    // Palitan ang BloomCraftApp() kung iba ang pangalan ng root widget sa main.dart
    await tester.pumpWidget(const BloomCraftApp());
  });
}
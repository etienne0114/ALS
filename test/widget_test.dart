import 'package:flutter_test/flutter_test.dart';
import 'package:angular_leaf_app/app.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that we see the app title or something from our dashboard
    // Since we use MaterialApp.router, we might need to wait for navigation
    await tester.pumpAndSettle();

    expect(find.text('Dashboard Placeholder'), findsOneWidget);
  });
}

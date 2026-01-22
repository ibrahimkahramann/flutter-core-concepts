import 'package:flutter_test/flutter_test.dart';
import 'package:widget_lifecycle_demo/main.dart';

void main() {
  testWidgets('Navigation and Timer smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify 'Home Page' is visible.
    expect(find.text('Home Page'), findsOneWidget);
    expect(find.text('Start Demo (Go to Counter)'), findsOneWidget);

    // Tap the button to navigate to CounterPage
    await tester.tap(find.text('Start Demo (Go to Counter)'));
    await tester.pumpAndSettle(); // Wait for navigation animation

    // Verify 'Counter' page is visible.
    expect(find.text('Counter'), findsOneWidget);
    
    // Check initial counter value.
    expect(find.text('Time: 0'), findsOneWidget);
  });
}

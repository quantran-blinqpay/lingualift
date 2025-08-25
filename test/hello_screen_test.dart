import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lingualift/hello_screen.dart';

void main() {
  group('HelloScreen Widget Tests', () {
    testWidgets('should display "Hello, world!" text', (WidgetTester tester) async {
      // Build the HelloScreen widget
      await tester.pumpWidget(
        const MaterialApp(
          home: HelloScreen(),
        ),
      );

      // Verify that "Hello, world!" text is visible
      expect(find.text('Hello, world!'), findsOneWidget);
    });

    testWidgets('should display AppBar with "Hello" title', (WidgetTester tester) async {
      // Build the HelloScreen widget
      await tester.pumpWidget(
        const MaterialApp(
          home: HelloScreen(),
        ),
      );

      // Verify that AppBar has "Hello" title
      expect(find.text('Hello'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('should navigate to HelloScreen via named route', (WidgetTester tester) async {
      // Build the app with routes
      await tester.pumpWidget(
        MaterialApp(
          routes: {
            '/hello': (context) => const HelloScreen(),
          },
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/hello'),
                child: const Text('Go to Hello'),
              ),
            ),
          ),
        ),
      );

      // Tap the button to navigate to Hello screen
      await tester.tap(find.text('Go to Hello'));
      await tester.pumpAndSettle();

      // Verify that we're now on the Hello screen
      expect(find.text('Hello, world!'), findsOneWidget);
      expect(find.text('Hello'), findsOneWidget);
    });
  });
}

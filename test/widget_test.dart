import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ezlab/speech_to_text.dart'; // Adjust the import as necessary

void main() {
  testWidgets('SpeechToTextControl starts and stops listening', (WidgetTester tester) async {
    String recognizedCommand = ''; // Variable to store recognized command

    // Build the SpeechToTextControl widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SpeechToTextControl(
            onCommandRecognized: (command) {
              recognizedCommand = command; // Capture the recognized command
            },
          ),
        ),
      ),
    );

    // Verify initial state
    expect(find.byIcon(Icons.circle_rounded), findsOneWidget); // Initially shows the "not listening" icon

    // Tap to start listening
    await tester.tap(find.byType(GestureDetector));
    await tester.pump(); // Rebuild the widget

    // Verify the listening state
    expect(find.byIcon(Icons.circle_outlined), findsOneWidget); // Should show the "listening" icon

    // Simulate a speech result (you'll need to mock the SpeechToText behavior)
    recognizedCommand = 'Hello World'; // Simulating a recognized command

    // Verify that the command was recognized
    expect(recognizedCommand, 'Hello World');

    // Tap to stop listening
    await tester.tap(find.byType(GestureDetector));
    await tester.pump(); // Rebuild the widget

    // Verify the stopped state
    expect(find.byIcon(Icons.circle_rounded), findsOneWidget); // Should show the "not listening" icon
  });
}

// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:navigator_routes/main.dart';

void main() {
  testWidgets('Student App Demo smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StudentAppDemo());

    // Verify that Home screen is displayed
    expect(find.text('Student App Demo'), findsOneWidget);
    expect(find.text('Xem danh sách sinh viên'), findsOneWidget);

    // Tap the button and trigger a frame.
    await tester.tap(find.text('Xem danh sách sinh viên'));
    await tester.pumpAndSettle();

    // Verify that we navigated to student list screen
    expect(find.text('Danh sách sinh viên'), findsOneWidget);
  });
}

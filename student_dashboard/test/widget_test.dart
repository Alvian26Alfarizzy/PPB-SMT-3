import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:student_dashboard/main.dart';

void main() {
  testWidgets('Student Dashboard interactive features test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StudentDashboardApp());

    // Counter starts at 0 and cannot go below 0.
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    // Increment and reset counter.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    // Favorite toggle updates icon.
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    // Bottom navigation switches to Courses and Profile tabs.
    await tester.tap(find.text('Courses').last);
    await tester.pumpAndSettle();
    expect(find.text('My Courses'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Informasi Mahasiswa'), findsOneWidget);
  });
}

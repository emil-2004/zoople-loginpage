import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_123/main.dart';

void main() {
  testWidgets('Karunya University login portal renders and validates inputs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KarunyaPortalApp());

    expect(find.textContaining('KARUNYA'), findsOneWidget);
    expect(find.text('College Login Portal'), findsOneWidget);
    expect(find.byKey(const Key('username_field')), findsOneWidget);
    expect(find.byKey(const Key('password_field')), findsOneWidget);
    expect(find.byKey(const Key('submit_button')), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);

    // Submitting empty form triggers validation errors.
    await tester.ensureVisible(find.byKey(const Key('submit_button')));
    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your username'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
  });

  testWidgets('Role switch, password visibility, and submit flow work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KarunyaPortalApp());

    // Switch role to Faculty.
    await tester.tap(find.text('Faculty'));
    await tester.pumpAndSettle();
    expect(find.text('Faculty ID / Username'), findsOneWidget);

    // Toggle password visibility.
    await tester.tap(find.byKey(const Key('toggle_password_visibility')));
    await tester.pump();

    // Enter valid credentials and submit.
    await tester.enterText(
      find.byKey(const Key('username_field')),
      'KU2026FAC01',
    );
    await tester.enterText(
      find.byKey(const Key('password_field')),
      'secret123',
    );

    await tester.ensureVisible(find.byKey(const Key('submit_button')));
    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, KU2026FAC01'), findsOneWidget);
    expect(find.text('Faculty Portal'), findsOneWidget);
    expect(find.text('Karunya University'), findsOneWidget);

    // Sign out returns to login portal.
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    expect(find.text('College Login Portal'), findsOneWidget);
  });
}

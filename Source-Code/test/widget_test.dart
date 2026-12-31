import 'package:flutter_test/flutter_test.dart';

import 'package:filevia/app.dart';

void main() {
  testWidgets('Filevia splash screen renders and transitions to onboarding',
      (tester) async {
    await tester.pumpWidget(const FileviaApp());
    expect(find.text('Filevia'), findsOneWidget);
    expect(find.text('Preparing your workspace...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Filevia'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Government Documents'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Smart Document Naming'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('Filevia main shell renders five navigation tabs', (tester) async {
    await tester.pumpWidget(const FileviaApp(initialShowSplash: false));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Documents'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}

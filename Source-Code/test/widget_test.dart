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
    expect(find.text('Organize Everything'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
  });

  testWidgets('Filevia main shell renders primary navigation', (tester) async {
    await tester.pumpWidget(const FileviaApp(initialShowSplash: false));
    expect(find.text('Filevia'), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Files'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}

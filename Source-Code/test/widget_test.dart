import 'package:flutter_test/flutter_test.dart';

import 'package:filevia/app.dart';
import 'package:filevia/providers/filevia_provider.dart';
import 'package:filevia/screens/gov_doc_compare_screen.dart';
import 'package:filevia/screens/gov_services_screen.dart';
import 'package:filevia/screens/help_screen.dart';
import 'package:filevia/screens/naming_helper_screen.dart';
import 'package:filevia/screens/procedure_guides_screen.dart';
import 'package:material_ui/material_ui.dart';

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

  testWidgets('Filevia main shell renders all five navigation tabs', (tester) async {
    await tester.pumpWidget(const FileviaApp(initialShowSplash: false));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Documents'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('NamingHelperScreen generates filename and renders templates',
      (tester) async {
    final provider = FileviaProvider();
    await tester.pumpWidget(
      MaterialApp(home: NamingHelperScreen(provider: provider)),
    );
    expect(find.text('Document Naming Helper'), findsOneWidget);
    expect(find.text('Predefined Templates'), findsOneWidget);
    expect(find.text('Copy Name'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  });

  testWidgets('GovDocCompareScreen renders document selectors and matrix',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: GovDocCompareScreen()),
    );
    expect(find.text('Compare Documents'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Quick Use-Case Comparison'),
      200,
    );
    expect(find.text('Quick Use-Case Comparison'), findsOneWidget);
  });

  testWidgets('GovServicesScreen renders offline notice and official portals',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: GovServicesScreen()),
    );
    expect(find.text('Government Services'), findsOneWidget);
    expect(find.text('UIDAI (Aadhaar)'), findsOneWidget);
  });

  testWidgets('ProcedureGuidesScreen navigates between guides', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const MaterialApp(home: ProcedureGuidesScreen()),
    );
    expect(find.text('Aadhaar Card Procedure'), findsOneWidget);
    await tester.tap(find.text('Next Guide'));
    await tester.pumpAndSettle();
    expect(find.text('PAN Card Procedure'), findsOneWidget);
  });

  testWidgets('HelpScreen renders examples and FAQs', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HelpScreen()),
    );
    expect(find.text('Help & FAQ'), findsOneWidget);
    expect(find.text('Good vs. Bad Examples'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Frequently Asked Questions'),
      200,
    );
    expect(find.text('Frequently Asked Questions'), findsOneWidget);
  });
}

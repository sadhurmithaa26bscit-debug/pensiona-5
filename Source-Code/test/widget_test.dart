import 'package:flutter_test/flutter_test.dart';
import 'package:pensiona/app.dart';
import 'package:pensiona/models/pension_plan.dart';
import 'package:pensiona/screens/search_screen.dart';
import 'package:pensiona/screens/quiz_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('PensionPlan computes corpus and monthly pension', () {
    final plan = PensionPlan(
      id: 'test-1',
      label: 'Sample Plan',
      currentAge: 30,
      retirementAge: 60,
      monthlyContribution: 10000,
      existingSavings: 100000,
      annualReturnRate: 8,
      annuityRate: 6,
      createdAt: DateTime(2026, 12, 31),
    );

    expect(plan.yearsToRetire, 30);
    expect(plan.totalInvested, 3700000);
    expect(plan.projectedCorpus, greaterThan(plan.totalInvested));
    expect(plan.estimatedMonthlyPension, greaterThan(0));
  });

  testWidgets('Welcome screen navigates to 5-tab dashboard', (tester) async {
    await tester.pumpWidget(const PensionaApp());
    await tester.pumpAndSettle();

    expect(find.text('Pensiona'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Topics'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Recent'), findsOneWidget);

    await tester.tap(find.text('Categories'));
    await tester.pumpAndSettle();
    expect(find.text('Government Pension'), findsOneWidget);

    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Popular Topics'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Quiz Scores'), findsOneWidget);

    await tester.tap(find.text('Recent'));
    await tester.pumpAndSettle();
    expect(find.text('Recently Viewed Guides'), findsOneWidget);
  });

  testWidgets('SearchScreen filters categories and glossary terms',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'annuity');
    await tester.pumpAndSettle();

    expect(find.text('Annuity'), findsOneWidget);
  });

  testWidgets('QuizScreen displays score prompt when incomplete',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Calculate Score'), 200);
    await tester.tap(find.text('Calculate Score'));
    await tester.pumpAndSettle();

    expect(
      find.text('Please answer all questions to see your score.'),
      findsOneWidget,
    );
  });
}

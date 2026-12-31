import 'package:flutter_test/flutter_test.dart';
import 'package:pensiona/app.dart';
import 'package:pensiona/models/pension_plan.dart';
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

  testWidgets('Pensiona renders home dashboard and bottom navigation',
      (tester) async {
    await tester.pumpWidget(const PensionaApp());
    await tester.pumpAndSettle();

    expect(find.text('Pensiona'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}

import 'package:material_ui/material_ui.dart';

import '../models/pension_plan.dart';
import '../utils/formatters.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({
    super.key,
    required this.onSavePlan,
  });

  final Future<void> Function(PensionPlan plan) onSavePlan;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _labelController = TextEditingController(text: 'Retirement Plan');
  final _currentAgeController = TextEditingController(text: '28');
  final _retirementAgeController = TextEditingController(text: '60');
  final _monthlyController = TextEditingController(text: '10000');
  final _savingsController = TextEditingController(text: '150000');
  final _returnController = TextEditingController(text: '8.5');
  final _annuityController = TextEditingController(text: '6.0');

  PensionPlan? _result;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _result = _buildPreview();
  }

  @override
  void dispose() {
    _labelController.dispose();
    _currentAgeController.dispose();
    _retirementAgeController.dispose();
    _monthlyController.dispose();
    _savingsController.dispose();
    _returnController.dispose();
    _annuityController.dispose();
    super.dispose();
  }

  PensionPlan? _buildPreview() {
    final currentAge = int.tryParse(_currentAgeController.text.trim());
    final retirementAge = int.tryParse(_retirementAgeController.text.trim());
    final monthly = double.tryParse(_monthlyController.text.trim());
    final savings = double.tryParse(_savingsController.text.trim());
    final annualReturn = double.tryParse(_returnController.text.trim());
    final annuity = double.tryParse(_annuityController.text.trim());

    if (currentAge == null ||
        retirementAge == null ||
        monthly == null ||
        savings == null ||
        annualReturn == null ||
        annuity == null) {
      return null;
    }

    if (currentAge < 18 ||
        retirementAge <= currentAge ||
        monthly < 0 ||
        savings < 0 ||
        annualReturn < 0 ||
        annuity <= 0) {
      return null;
    }

    return PensionPlan(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      label: _labelController.text.trim().isEmpty
          ? 'Retirement Plan'
          : _labelController.text.trim(),
      currentAge: currentAge,
      retirementAge: retirementAge,
      monthlyContribution: monthly,
      existingSavings: savings,
      annualReturnRate: annualReturn,
      annuityRate: annuity,
      createdAt: DateTime.now(),
    );
  }

  void _calculate() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _result = _buildPreview();
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final plan = _buildPreview();
    if (plan == null) return;

    setState(() {
      _saving = true;
      _result = plan;
    });
    await widget.onSavePlan(plan);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved "${plan.label}" locally.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final result = _result;

    return SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Pension Calculator',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Estimate your retirement corpus and monthly pension payout.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _labelController,
              decoration: const InputDecoration(
                labelText: 'Plan Name',
                prefixIcon: Icon(Icons.label_outline),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _currentAgeController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Current Age',
                      suffixText: 'yrs',
                    ),
                    validator: (value) {
                      final n = int.tryParse(value?.trim() ?? '');
                      if (n == null || n < 18 || n > 80) return '18–80';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _retirementAgeController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Retire Age',
                      suffixText: 'yrs',
                    ),
                    validator: (value) {
                      final current =
                          int.tryParse(_currentAgeController.text.trim()) ?? 0;
                      final n = int.tryParse(value?.trim() ?? '');
                      if (n == null || n <= current || n > 90) {
                        return '> $current';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _monthlyController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Monthly Contribution (₹)',
                prefixIcon: Icon(Icons.calendar_month_outlined),
              ),
              validator: (value) {
                final n = double.tryParse(value?.trim() ?? '');
                if (n == null || n < 0) return 'Enter a valid amount';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _savingsController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Existing Savings (₹)',
                prefixIcon: Icon(Icons.savings_outlined),
              ),
              validator: (value) {
                final n = double.tryParse(value?.trim() ?? '');
                if (n == null || n < 0) return 'Enter a valid amount';
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _returnController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Expected Return',
                      suffixText: '%/yr',
                    ),
                    validator: (value) {
                      final n = double.tryParse(value?.trim() ?? '');
                      if (n == null || n < 0 || n > 30) return '0–30%';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _annuityController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Annuity Rate',
                      suffixText: '%/yr',
                    ),
                    validator: (value) {
                      final n = double.tryParse(value?.trim() ?? '');
                      if (n == null || n <= 0 || n > 20) return '1–20%';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _calculate,
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Calculate'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: const Icon(Icons.bookmark_add_outlined),
                    label: Text(_saving ? 'Saving...' : 'Save Plan'),
                  ),
                ),
              ],
            ),
            if (result != null) ...[
              const SizedBox(height: 20),
              Card(
                color: colors.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Projected Corpus',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formatCurrency(result.projectedCorpus),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const Divider(height: 24),
                      _ResultRow(
                        label: 'Investment Horizon',
                        value: '${result.yearsToRetire} years',
                      ),
                      _ResultRow(
                        label: 'Total Invested',
                        value: formatCurrency(result.totalInvested),
                      ),
                      _ResultRow(
                        label: 'Estimated Growth',
                        value: formatCurrency(result.estimatedInterestEarned),
                      ),
                      _ResultRow(
                        label: 'Estimated Monthly Pension',
                        value: formatCurrency(result.estimatedMonthlyPension),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Contributions vs. Compounding Growth',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: result.projectedCorpus <= 0
                              ? 0
                              : (result.totalInvested / result.projectedCorpus)
                                  .clamp(0.0, 1.0),
                          minHeight: 12,
                          backgroundColor: const Color(0xFFA8E6CF),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Dark bar = money you contribute • Light green = assumed return growth',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onPrimaryContainer.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Educational estimate only: actual retirement returns '
                        'vary with market performance and scheme rules.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

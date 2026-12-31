import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  static const _terms = [
    (
      term: 'Pension',
      definition:
          'A regular income paid to you after you stop working, usually every month, to help cover your everyday living expenses.',
      example:
          'After retiring at 60, Mr. Rao receives ₹25,000 every month from his pension fund.',
    ),
    (
      term: 'Retirement',
      definition:
          'The stage of life when you leave your full-time job or career and rely on your pension, savings, and investments for income.',
      example:
          'Meera plans her retirement for age 60 so she can spend more time with family without worrying about monthly bills.',
    ),
    (
      term: 'Contribution',
      definition:
          'The money you (and sometimes your employer) put into a pension or retirement account regularly, such as every month or year.',
      example:
          'Karthik makes a monthly contribution of ₹5,000 into his NPS account.',
    ),
    (
      term: 'Beneficiary',
      definition:
          'The person who is legally entitled to receive the money or benefits from a pension or retirement account.',
      example:
          'When a pension scheme pays survivor benefits to a spouse, the spouse is the beneficiary.',
    ),
    (
      term: 'Nominee',
      definition:
          'The person you officially name in your account records to receive your pension savings or claim amount if something happens to you.',
      example:
          'Suresh adds his wife as the nominee in his EPF and NPS forms so the claim process is smooth.',
    ),
    (
      term: 'Annuity',
      definition:
          'A financial plan where you use a lump sum from your retirement savings to buy guaranteed, regular payments for life or a fixed period.',
      example:
          'At retirement, Anita invests part of her corpus in an annuity so she gets a steady income every month.',
    ),
    (
      term: 'Monthly Payout',
      definition:
          'The fixed or variable amount of pension money deposited into your bank account every month after retirement.',
      example:
          'If your projected corpus generates ₹360,000 a year, your estimated monthly payout is ₹30,000.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pension Glossary'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              color: AppTheme.navy,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.menu_book_outlined,
                          color: AppTheme.lightGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Simple Pension Terms',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Beginner-friendly definitions of the most common words '
                      'you will see while planning your retirement.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.white.withValues(alpha: 0.85),
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            for (final entry in _terms) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.lightGreen,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          entry.term,
                          style: const TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        entry.definition,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurface,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Example: ${entry.example}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontStyle: FontStyle.italic,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}

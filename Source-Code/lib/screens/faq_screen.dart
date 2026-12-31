import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    (
      question: 'When should I start saving for my pension?',
      answer:
          'The earlier you start, the better. Even small monthly savings in your 20s grow much larger by retirement because compounding works over a longer time.',
    ),
    (
      question: 'Can I have more than one pension account?',
      answer:
          'Yes. Many salaried workers have EPF through their employer and also invest in NPS or a personal retirement plan for extra security.',
    ),
    (
      question: 'What happens to my pension if I change jobs?',
      answer:
          'Your NPS account stays with you for life, and your EPF balance can be transferred to your new employer using your Universal Account Number (UAN).',
    ),
    (
      question: 'Why is adding a nominee so important?',
      answer:
          'A nominee makes it much easier and faster for your spouse or family to receive your retirement savings or family pension if something happens to you.',
    ),
    (
      question: 'What is the difference between a lump sum and a monthly payout?',
      answer:
          'A lump sum gives you a large amount of money at once when you retire. A monthly payout spreads your savings into steady income deposited every month.',
    ),
    (
      question: 'Do I need a lot of money to start NPS?',
      answer:
          'No. You can start with small, affordable contributions and increase the amount gradually as your income grows.',
    ),
    (
      question: 'Are Pensiona calculations stored online?',
      answer:
          'No. Everything in Pensiona is calculated and saved offline on your own device. No login or cloud account is required.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Frequently Asked Questions'),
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
                          Icons.help_outline_rounded,
                          color: AppTheme.lightGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Pension FAQs',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap any question below to read a simple, clear answer.',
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
            for (final faq in _faqs) ...[
              Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  title: Text(
                    faq.question,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        faq.answer,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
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

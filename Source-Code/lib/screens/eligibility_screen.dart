import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EligibilityScreen extends StatelessWidget {
  const EligibilityScreen({super.key});

  static const _ageRows = [
    (
      scheme: 'National Pension Scheme (NPS)',
      entryAge: '18 – 70 years',
      payoutAge: '60 years (exit option)',
    ),
    (
      scheme: 'Government Pension',
      entryAge: 'At joining service',
      payoutAge: '58 – 60 years (varies)',
    ),
    (
      scheme: 'Private Pension / EPF',
      entryAge: 'From first salaried job',
      payoutAge: '58 years (full pension)',
    ),
    (
      scheme: 'Family Pension',
      entryAge: 'Registered nominee / spouse',
      payoutAge: 'Starts upon claim approval',
    ),
    (
      scheme: 'Disability Pension',
      entryAge: 'Active eligible worker',
      payoutAge: 'After medical certification',
    ),
  ];

  static const _conditions = [
    (
      title: 'Government Pension',
      points: [
        'Must be a confirmed central or state government employee.',
        'Minimum qualifying service years are required (typically 10–20 years depending on rules).',
        'Pension is calculated based on last drawn salary or average emoluments.',
      ],
    ),
    (
      title: 'Private Pension / EPF',
      points: [
        'Employer and employee contribute monthly to the provident fund.',
        'For EPS monthly pension, at least 10 years of eligible service is generally required.',
        'Keep your Universal Account Number (UAN) linked across job changes.',
      ],
    ),
    (
      title: 'National Pension Scheme (NPS)',
      points: [
        'Open to Indian citizens (resident and non-resident) aged 18 to 70.',
        'Tier I is mandatory for tax-saving retirement investment.',
        'At least one minimum yearly contribution is required to keep the account active.',
      ],
    ),
    (
      title: 'Family Pension',
      points: [
        'Paid to the spouse, eligible children, or dependent parents after a covered employee passes away.',
        'Updated nominee records help avoid delays during verification.',
        'Requires a death certificate, identity proof, and bank details.',
      ],
    ),
    (
      title: 'Disability Pension',
      points: [
        'Applies when a worker suffers a certified permanent or long-term disability.',
        'Official medical board certification is required to determine eligibility.',
        'Payout depends on the disability percentage and applicable scheme rules.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pension Eligibility'),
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
                          Icons.fact_check_outlined,
                          color: AppTheme.lightGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Who Can Apply?',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Pension eligibility depends on your age, employment type, '
                      'minimum years of service, and scheme-specific rules. '
                      'Always verify current government circulars before submitting a claim.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.white.withValues(alpha: 0.85),
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Age Requirements',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 10),
            for (final row in _ageRows) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        row.scheme,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Entry: ${row.entryAge}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Payout: ${row.payoutAge}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.lightGreenDeep,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 16),
            Text(
              'Scheme-Specific Conditions',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 10),
            for (final item in _conditions) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final point in item.points)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                size: 17,
                                color: AppTheme.lightGreenDeep,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  point,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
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

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ApplicationGuideScreen extends StatelessWidget {
  const ApplicationGuideScreen({super.key});

  static const _steps = [
    (
      number: '1',
      title: 'Check Your Eligibility',
      body:
          'Confirm your age, qualifying service years, and the exact pension scheme that applies to your job or category.',
    ),
    (
      number: '2',
      title: 'Collect Required Documents',
      body:
          'Gather your identity proof, age proof, bank passbook or cancelled cheque, passport-size photos, service records, and nomination details.',
    ),
    (
      number: '3',
      title: 'Match Your Personal Details',
      body:
          'Make sure your name, date of birth, and bank account number match exactly across Aadhaar, PAN, and employment records.',
    ),
    (
      number: '4',
      title: 'Submit the Application',
      body:
          'Fill out the official pension form online through the authorized portal or offline at your HR department, bank branch, or pension office.',
    ),
    (
      number: '5',
      title: 'Complete Verification',
      body:
          'Your employer, bank, or pension authority verifies your service history, documents, and medical or nominee records if applicable.',
    ),
    (
      number: '6',
      title: 'Receive Your Pension & Track It',
      body:
          'Once approved, your Pension Payment Order (PPO) or account number is issued and monthly payouts are credited directly to your bank account.',
    ),
  ];

  static const _places = [
    (
      icon: Icons.account_balance_outlined,
      scheme: 'Government Pension',
      where:
          'Through your department’s HR/Accounts office and the official Bhavishya or state pension portal.',
    ),
    (
      icon: Icons.business_center_outlined,
      scheme: 'Private Pension / EPF',
      where:
          'Online via the EPFO Unified Member Portal using your UAN, or through your employer’s HR team.',
    ),
    (
      icon: Icons.shield_outlined,
      scheme: 'National Pension Scheme (NPS)',
      where:
          'Online through the eNPS portal, or in person at authorized banks and Point of Presence (PoP) centres.',
    ),
    (
      icon: Icons.family_restroom_outlined,
      scheme: 'Family Pension',
      where:
          'At the pensioner’s last employing office, the pension-disbursing bank branch, or the state treasury office.',
    ),
    (
      icon: Icons.accessible_outlined,
      scheme: 'Disability Pension',
      where:
          'Through your employer/service record office along with certified reports from an authorized medical board.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('How to Apply'),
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
                          Icons.route_outlined,
                          color: AppTheme.lightGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Step-by-Step Procedure',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Follow these six simple steps to apply for a pension '
                      'and know exactly where to submit your form.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.white.withValues(alpha: 0.85),
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Application Steps',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 10),
            for (final step in _steps) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppTheme.lightGreen,
                        child: Text(
                          step.number,
                          style: const TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              step.body,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                                height: 1.4,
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
            const SizedBox(height: 14),
            Text(
              'Where to Apply',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 10),
            for (final place in _places) ...[
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.navy,
                    child: Icon(place.icon, color: AppTheme.lightGreen),
                  ),
                  title: Text(
                    place.scheme,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      place.where,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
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

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  static const _sections = [
    (
      icon: Icons.badge_outlined,
      title: 'Identity Proof',
      subtitle: 'Confirms who you are when opening or claiming a pension.',
      items: [
        'Aadhaar Card (with updated name and photo)',
        'PAN Card (required for tax and NPS accounts)',
        'Passport or Voter ID Card',
        'Driving Licence (accepted by many banks and offices)',
      ],
    ),
    (
      icon: Icons.cake_outlined,
      title: 'Age Proof',
      subtitle: 'Verifies that you meet the minimum entry or retirement age.',
      items: [
        'Birth Certificate issued by a local authority',
        'School Leaving Certificate or 10th/12th Marksheet',
        'Passport or Aadhaar Card showing full date of birth',
        'Service Record Book (for government employees)',
      ],
    ),
    (
      icon: Icons.account_balance_outlined,
      title: 'Bank Details',
      subtitle: 'Ensures your monthly pension is deposited directly to you.',
      items: [
        'Active savings bank account number (preferably single or joint with spouse)',
        'Cancelled cheque leaf or first page of the bank passbook',
        'Bank name, branch address, and correct IFSC code',
        'Aadhaar-linked account for smooth Direct Benefit Transfer (DBT)',
      ],
    ),
    (
      icon: Icons.description_outlined,
      title: 'Application Documents',
      subtitle: 'Forms and records needed to process your pension smoothly.',
      items: [
        'Completed pension application or NPS registration form',
        'Recent passport-size colour photographs',
        'Service certificate, retirement order, or employment letter',
        'Nomination form with nominee name, relationship, and ID details',
        'Medical certificate (if applying for a disability pension)',
        'Death certificate (if applying for a family pension)',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Required Documents'),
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
                          Icons.folder_open_outlined,
                          color: AppTheme.lightGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Pension Document Checklist',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Keeping clear photocopies and digital scans of these '
                      'common documents helps avoid delays when applying for '
                      'or claiming any pension scheme.',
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
            for (final section in _sections) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppTheme.lightGreen,
                            child: Icon(
                              section.icon,
                              color: AppTheme.navy,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  section.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colors.primary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  section.subtitle,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      for (final item in section.items)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                size: 18,
                                color: AppTheme.lightGreenDeep,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item,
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
              const SizedBox(height: 12),
            ],
            Card(
              color: colors.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: colors.onPrimaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Tip: Make sure your name and date of birth match '
                        'exactly across your Aadhaar, PAN, bank passbook, and '
                        'service records before submitting.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onPrimaryContainer,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

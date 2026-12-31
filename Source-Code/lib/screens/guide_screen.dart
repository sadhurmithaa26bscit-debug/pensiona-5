import 'package:material_ui/material_ui.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const _items = [
    (
      icon: Icons.rocket_launch_outlined,
      title: 'Start Early for Compounding',
      body:
          'Starting even 5 years earlier can dramatically increase your retirement corpus because monthly returns compound over a longer horizon.',
    ),
    (
      icon: Icons.balance_outlined,
      title: 'Diversify Your Retirement Mix',
      body:
          'Balance growth assets during your working years with stable income instruments such as annuities or bonds as you near retirement.',
    ),
    (
      icon: Icons.local_atm_outlined,
      title: 'Plan for Inflation',
      body:
          'Revisit your monthly contribution every year and consider stepping it up as your income grows to protect future purchasing power.',
    ),
    (
      icon: Icons.shield_outlined,
      title: 'Offline & Private by Design',
      body:
          'Pensiona calculates and stores all your retirement projections locally on your device with no login or cloud account required.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Retirement Guide',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Practical tips for building a dependable pension.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          for (final item in _items) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      child: Icon(item.icon, color: colors.onPrimaryContainer),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.body,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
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
        ],
      ),
    );
  }
}

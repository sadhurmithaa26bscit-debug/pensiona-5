import 'package:material_ui/material_ui.dart';

import '../models/pension_plan.dart';
import '../utils/formatters.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.latestPlan,
    required this.savedCount,
    required this.onCalculate,
    required this.onOpenHistory,
  });

  final PensionPlan? latestPlan;
  final int savedCount;
  final VoidCallback onCalculate;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final plan = latestPlan;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Pensiona',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Plan your retirement corpus and monthly pension offline.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.account_balance_wallet_outlined,
                          color: colors.onPrimaryContainer),
                      const SizedBox(width: 8),
                      Text(
                        plan == null ? 'Ready to Plan' : plan.label,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    plan == null
                        ? '₹0'
                        : formatCompactCurrency(plan.projectedCorpus),
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    plan == null
                        ? 'Create your first projection to estimate your retirement corpus.'
                        : 'Projected corpus at age ${plan.retirementAge} (${plan.yearsToRetire} years)',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: onCalculate,
                    icon: const Icon(Icons.calculate_outlined),
                    label: Text(
                      plan == null ? 'Start Calculation' : 'New Projection',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  icon: Icons.payments_outlined,
                  label: 'Est. Monthly Pension',
                  value: plan == null
                      ? '—'
                      : formatCompactCurrency(plan.estimatedMonthlyPension),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  icon: Icons.bookmark_outline,
                  label: 'Saved Plans',
                  value: '$savedCount',
                ),
              ),
            ],
          ),
          if (plan != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    icon: Icons.savings_outlined,
                    label: 'Total Invested',
                    value: formatCompactCurrency(plan.totalInvested),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricCard(
                    icon: Icons.trending_up_outlined,
                    label: 'Growth Earned',
                    value: formatCompactCurrency(plan.estimatedInterestEarned),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colors.secondaryContainer,
                child: Icon(Icons.history, color: colors.onSecondaryContainer),
              ),
              title: const Text('Review Saved Projections'),
              subtitle: Text(
                savedCount == 0
                    ? 'No plans saved yet.'
                    : '$savedCount projection(s) stored locally on this device.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenHistory,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 22, color: theme.colorScheme.primary),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

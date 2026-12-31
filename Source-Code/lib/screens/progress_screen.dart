import 'package:material_ui/material_ui.dart';

import '../models/guide_data.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.completedIds,
    required this.onContinueLearning,
  });

  final Set<String> completedIds;
  final VoidCallback onContinueLearning;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final total = kGuideTopics.length;
    final done = completedIds.length;
    final ratio = total == 0 ? 0.0 : done / total;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Learning Progress',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Track the pension guides you have completed.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: AppTheme.navy,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${(ratio * 100).round()}% Complete',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppTheme.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$done of $total guides completed',
                    style: TextStyle(
                      color: AppTheme.white.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 10,
                      backgroundColor: AppTheme.white.withValues(alpha: 0.2),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.lightGreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.lightGreen,
                      foregroundColor: AppTheme.navy,
                    ),
                    onPressed: onContinueLearning,
                    icon: const Icon(Icons.menu_book_outlined),
                    label: const Text('Explore Popular Topics'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (final topic in kGuideTopics) ...[
            Card(
              child: ListTile(
                leading: Icon(
                  completedIds.contains(topic.id)
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: completedIds.contains(topic.id)
                      ? AppTheme.lightGreenDeep
                      : colors.onSurfaceVariant,
                ),
                title: Text(topic.title),
                subtitle: Text('${topic.category} • ${topic.readMinutes} min'),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

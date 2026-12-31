import 'package:material_ui/material_ui.dart';

import '../models/guide_data.dart';
import '../theme/app_theme.dart';

class RecentGuidesScreen extends StatelessWidget {
  const RecentGuidesScreen({
    super.key,
    required this.recentGuides,
    required this.onBrowseTopics,
  });

  final List<GuideTopic> recentGuides;
  final VoidCallback onBrowseTopics;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Recently Viewed Guides',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Quickly jump back into the guides you opened.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          if (recentGuides.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.history_edu_outlined,
                      size: 48,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No recently viewed guides yet',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Open a topic from Popular Topics to track it here.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: onBrowseTopics,
                      child: const Text('Browse Topics'),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final guide in recentGuides) ...[
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppTheme.lightGreen,
                    child: Icon(Icons.menu_book_outlined, color: AppTheme.navy),
                  ),
                  title: Text(
                    guide.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text('${guide.category} • ${guide.readMinutes} min read'),
                ),
              ),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

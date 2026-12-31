import 'package:material_ui/material_ui.dart';

import '../models/guide_data.dart';
import '../theme/app_theme.dart';

class TopicsScreen extends StatelessWidget {
  const TopicsScreen({
    super.key,
    required this.completedIds,
    required this.bookmarkedIds,
    required this.onOpenGuide,
    required this.onToggleBookmark,
  });

  final Set<String> completedIds;
  final Set<String> bookmarkedIds;
  final void Function(GuideTopic topic) onOpenGuide;
  final void Function(GuideTopic topic) onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final popular = kGuideTopics.where((t) => t.isPopular).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Popular Topics',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Most-read guides to strengthen your retirement plan.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          for (final topic in popular) ...[
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onOpenGuide(topic),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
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
                              topic.category,
                              style: const TextStyle(
                                color: AppTheme.navy,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: bookmarkedIds.contains(topic.id)
                                ? 'Remove bookmark'
                                : 'Bookmark guide',
                            visualDensity: VisualDensity.compact,
                            icon: Icon(
                              bookmarkedIds.contains(topic.id)
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              color: AppTheme.navy,
                              size: 22,
                            ),
                            onPressed: () => onToggleBookmark(topic),
                          ),
                          if (completedIds.contains(topic.id))
                            const Icon(
                              Icons.check_circle,
                              color: AppTheme.lightGreenDeep,
                              size: 20,
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        topic.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topic.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.lightGreen.withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.lightbulb_outline,
                                  size: 16,
                                  color: AppTheme.navy,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Real-life example',
                                  style: TextStyle(
                                    color: AppTheme.navy,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              topic.realLifeExample,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurface,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${topic.readMinutes} min read • Tap to mark viewed',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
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

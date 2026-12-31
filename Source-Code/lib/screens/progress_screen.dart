import 'package:material_ui/material_ui.dart';

import '../models/guide_data.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.completedIds,
    required this.quizScores,
    required this.totalQuizQuestions,
    required this.recentGuides,
    required this.onContinueLearning,
  });

  final Set<String> completedIds;
  final List<int> quizScores;
  final int totalQuizQuestions;
  final List<GuideTopic> recentGuides;
  final VoidCallback onContinueLearning;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final total = kGuideTopics.length;
    final done = completedIds.length;
    final ratio = total == 0 ? 0.0 : done / total;
    final bestScore = quizScores.isEmpty
        ? null
        : quizScores.reduce((a, b) => a > b ? a : b);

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
            'Track completed topics, quiz scores, and recently studied subjects.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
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
                    '$done of $total topics completed',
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
          const SizedBox(height: 20),
          // Quiz Scores Section
          Text(
            'Quiz Scores',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: quizScores.isEmpty
                  ? Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: AppTheme.lightGreen,
                          child: Icon(
                            Icons.quiz_outlined,
                            color: AppTheme.navy,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No quiz attempts yet. Take the Pension Quiz from Home to see your scores here.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Best Score',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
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
                                '$bestScore / $totalQuizQuestions',
                                style: const TextStyle(
                                  color: AppTheme.navy,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        for (var i = 0; i < quizScores.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              'Attempt ${i + 1}: ${quizScores[i]} / $totalQuizQuestions '
                              '(${((quizScores[i] / totalQuizQuestions) * 100).round()}%)',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 20),
          // Recently Studied Subjects
          Text(
            'Recently Studied Subjects',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 10),
          if (recentGuides.isEmpty)
            const Card(
              child: ListTile(
                leading: Icon(Icons.history_edu_outlined),
                title: Text('No subjects studied yet'),
                subtitle: Text('Open any guide to track it here.'),
              ),
            )
          else
            for (final guide in recentGuides.take(3)) ...[
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppTheme.navy,
                    child: Icon(
                      Icons.auto_stories_outlined,
                      color: AppTheme.lightGreen,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    guide.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text('${guide.category} • ${guide.readMinutes} min'),
                ),
              ),
              const SizedBox(height: 8),
            ],
          const SizedBox(height: 16),
          // Completed Topics Checklist
          Text(
            'Completed Topics',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 10),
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

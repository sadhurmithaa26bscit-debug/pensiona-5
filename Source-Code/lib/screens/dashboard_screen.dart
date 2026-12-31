import 'package:material_ui/material_ui.dart';

import '../models/guide_data.dart';
import '../models/pension_plan.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'application_guide_screen.dart';
import 'documents_screen.dart';
import 'eligibility_screen.dart';
import 'faq_screen.dart';
import 'glossary_screen.dart';
import 'quiz_screen.dart';
import 'reminders_screen.dart';
import 'saved_guides_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.latestPlan,
    required this.savedCount,
    required this.completedCount,
    required this.totalGuides,
    required this.recentGuides,
    required this.savedGuides,
    required this.onToggleBookmark,
    required this.onQuizCompleted,
    required this.textScale,
    required this.onTextScaleChanged,
    required this.onCalculate,
    required this.onOpenCategories,
    required this.onOpenTopics,
    required this.onOpenProgress,
    required this.onOpenRecent,
    required this.onOpenGuide,
  });

  final PensionPlan? latestPlan;
  final int savedCount;
  final int completedCount;
  final int totalGuides;
  final List<GuideTopic> recentGuides;
  final List<GuideTopic> savedGuides;
  final void Function(GuideTopic topic) onToggleBookmark;
  final void Function(int score, int total) onQuizCompleted;
  final double textScale;
  final ValueChanged<double> onTextScaleChanged;
  final VoidCallback onCalculate;
  final VoidCallback onOpenCategories;
  final VoidCallback onOpenTopics;
  final VoidCallback onOpenProgress;
  final VoidCallback onOpenRecent;
  final void Function(GuideTopic topic) onOpenGuide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progress = totalGuides == 0 ? 0.0 : completedCount / totalGuides;
    final popular = kGuideTopics.where((t) => t.isPopular).take(3).toList();
    final plan = latestPlan;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.navy,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  color: AppTheme.lightGreen,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pensiona',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  Text(
                    plan == null
                        ? 'Your retirement hub'
                        : 'Corpus: ${formatCompactCurrency(plan.projectedCorpus)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Search Pensiona',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SearchScreen(),
                  ),
                ),
                icon: const Icon(Icons.search_rounded),
              ),
              IconButton(
                tooltip: 'Profile & Settings',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SettingsScreen(
                      textScale: textScale,
                      onTextScaleChanged: onTextScaleChanged,
                    ),
                  ),
                ),
                icon: const Icon(Icons.settings_outlined),
              ),
              FilledButton.tonalIcon(
                onPressed: onCalculate,
                icon: const Icon(Icons.calculate_outlined, size: 18),
                label: const Text('Calc'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          // Learning Progress hero card
          Card(
            color: AppTheme.navy,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onOpenProgress,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Learning Progress',
                          style: TextStyle(
                            color: AppTheme.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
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
                            '${(progress * 100).round()}%',
                            style: const TextStyle(
                              color: AppTheme.navy,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$completedCount of $totalGuides guides completed',
                      style: TextStyle(
                        color: AppTheme.white.withValues(alpha: 0.8),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: AppTheme.white.withValues(alpha: 0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.lightGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Quick Reference Section
          Text(
            'Quick Reference',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickRefTile(
                  icon: Icons.fact_check_outlined,
                  label: 'Eligibility',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const EligibilityScreen(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _QuickRefTile(
                  icon: Icons.folder_open_outlined,
                  label: 'Documents',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const DocumentsScreen(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _QuickRefTile(
                  icon: Icons.route_outlined,
                  label: 'Steps',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ApplicationGuideScreen(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const EligibilityScreen(),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.fact_check_outlined,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Eligibility & Age Rules',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'See entry ages and scheme-specific conditions.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const DocumentsScreen(),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.folder_open_outlined,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Required Documents',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Identity proof, age proof, bank details, and forms.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ApplicationGuideScreen(),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.route_outlined,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'How to Apply',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Step-by-step procedures and where to submit.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const GlossaryScreen(),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.menu_book_outlined,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Pension Glossary',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Simple definitions of key retirement terms.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const FaqScreen(),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.help_outline_rounded,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Pension FAQs',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Common questions with simple, clear answers.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => QuizScreen(onQuizCompleted: onQuizCompleted),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.quiz_outlined,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Pension Quiz',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Multiple-choice questions with auto scoring.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SavedGuidesScreen(
                    savedGuides: savedGuides,
                    onToggleBookmark: onToggleBookmark,
                  ),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.bookmark_rounded,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Saved Guides',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                savedGuides.isEmpty
                    ? 'Bookmark important guides to read anytime.'
                    : '${savedGuides.length} guide(s) bookmarked.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const RemindersScreen(),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: AppTheme.lightGreen,
                child: Icon(
                  Icons.notifications_active_outlined,
                  color: AppTheme.navy,
                ),
              ),
              title: Text(
                'Study Reminders',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Optional alerts for guides and quizzes.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 20),
          // Pension Categories
          _SectionHeader(
            title: 'Pension Categories',
            actionLabel: 'See all',
            onAction: onOpenCategories,
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: [
              for (final cat in kPensionCategories)
                Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: onOpenCategories,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(cat.icon, color: colors.primary, size: 22),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cat.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${cat.topicCount} guides',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          // Popular Topics
          _SectionHeader(
            title: 'Popular Topics',
            actionLabel: 'View all',
            onAction: onOpenTopics,
          ),
          const SizedBox(height: 10),
          for (final topic in popular) ...[
            Card(
              child: ListTile(
                onTap: () => onOpenGuide(topic),
                leading: const CircleAvatar(
                  backgroundColor: AppTheme.lightGreen,
                  child: Icon(
                    Icons.local_fire_department_rounded,
                    color: AppTheme.navy,
                    size: 20,
                  ),
                ),
                title: Text(
                  topic.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text('${topic.category} • ${topic.readMinutes} min'),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 12),
          // Recently Viewed Guides
          _SectionHeader(
            title: 'Recently Viewed Guides',
            actionLabel: 'History',
            onAction: onOpenRecent,
          ),
          const SizedBox(height: 10),
          if (recentGuides.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.history_edu_outlined),
                title: const Text('No guides viewed yet'),
                subtitle: const Text('Tap any popular topic to get started.'),
              ),
            )
          else
            for (final guide in recentGuides.take(2)) ...[
              Card(
                child: ListTile(
                  onTap: onOpenRecent,
                  leading: const Icon(
                    Icons.menu_book_outlined,
                    color: AppTheme.lightGreenDeep,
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
        ],
      ),
    );
  }
}

class _QuickRefTile extends StatelessWidget {
  const _QuickRefTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppTheme.navy,
                child: Icon(icon, size: 18, color: AppTheme.lightGreen),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        TextButton(
          onPressed: onAction,
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

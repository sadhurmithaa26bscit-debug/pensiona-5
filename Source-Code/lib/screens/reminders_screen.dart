import 'package:material_ui/material_ui.dart';

import '../services/pension_storage.dart';
import '../theme/app_theme.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final PensionStorage _storage = PensionStorage();
  bool _guideReminder = false;
  bool _quizReminder = false;
  String _reminderTime = 'Evening (7:00 PM)';
  bool _loading = true;

  static const _timeOptions = [
    'Morning (9:00 AM)',
    'Afternoon (2:00 PM)',
    'Evening (7:00 PM)',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final saved = await _storage.loadReminders();
    if (!mounted) return;
    setState(() {
      _guideReminder = saved.guideReminder;
      _quizReminder = saved.quizReminder;
      _reminderTime = saved.reminderTime;
      _loading = false;
    });
  }

  Future<void> _save() async {
    await _storage.saveReminders(
      guideReminder: _guideReminder,
      quizReminder: _quizReminder,
      reminderTime: _reminderTime,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reminder preferences saved locally.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Optional Reminders'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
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
                                Icons.notifications_active_outlined,
                                color: AppTheme.lightGreen,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Stay on Track',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: AppTheme.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Turn on optional study reminders to read pension '
                            'guides and complete quizzes at your own pace.',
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
                  Card(
                    child: SwitchListTile(
                      secondary: const CircleAvatar(
                        backgroundColor: AppTheme.lightGreen,
                        child: Icon(
                          Icons.menu_book_outlined,
                          color: AppTheme.navy,
                        ),
                      ),
                      title: const Text('Pension Guide Reminder'),
                      subtitle: const Text(
                        'Gentle reminder to read one short pension guide.',
                      ),
                      value: _guideReminder,
                      onChanged: (value) {
                        setState(() => _guideReminder = value);
                        _save();
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    child: SwitchListTile(
                      secondary: const CircleAvatar(
                        backgroundColor: AppTheme.lightGreen,
                        child: Icon(
                          Icons.quiz_outlined,
                          color: AppTheme.navy,
                        ),
                      ),
                      title: const Text('Quiz Reminder'),
                      subtitle: const Text(
                        'Reminder to test your knowledge with a quick quiz.',
                      ),
                      value: _quizReminder,
                      onChanged: (value) {
                        setState(() => _quizReminder = value);
                        _save();
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Preferred Reminder Time',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final option in _timeOptions)
                        ChoiceChip(
                          label: Text(option),
                          selected: _reminderTime == option,
                          onSelected: (_) {
                            setState(() => _reminderTime = option);
                            _save();
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Card(
                    color: colors.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        'Note: Reminder settings are optional and stored offline '
                        'on your device. You can turn them off anytime.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onPrimaryContainer,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

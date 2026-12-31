import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.onQuizCompleted,
  });

  final void Function(int score, int total)? onQuizCompleted;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = <_QuizQuestion>[
    _QuizQuestion(
      question: 'What is the main purpose of a pension?',
      options: [
        'To provide regular income after retirement',
        'To pay short-term shopping bills',
        'To replace a bank loan',
        'To buy a new vehicle every year',
      ],
      correctIndex: 0,
      explanation:
          'A pension gives you steady income after you stop working so you can cover everyday living costs.',
    ),
    _QuizQuestion(
      question: 'Which NPS account is mainly used for long-term retirement savings?',
      options: [
        'Savings Account',
        'Tier I Account',
        'Current Account',
        'Recurring Deposit',
      ],
      correctIndex: 1,
      explanation:
          'Tier I is the primary NPS retirement account and offers tax benefits with long-term lock-in rules.',
    ),
    _QuizQuestion(
      question: 'Who is a nominee in a pension account?',
      options: [
        'Your bank branch manager',
        'The tax officer reviewing your form',
        'The person you name to receive funds if something happens to you',
        'Any colleague at your workplace',
      ],
      correctIndex: 2,
      explanation:
          'Adding a nominee ensures your family or chosen recipient can claim your savings smoothly.',
    ),
    _QuizQuestion(
      question: 'What does an annuity provide at retirement?',
      options: [
        'A one-time penalty fee',
        'A credit card with no limit',
        'Regular guaranteed payouts over time',
        'Free foreign travel tickets',
      ],
      correctIndex: 2,
      explanation:
          'An annuity turns a lump-sum corpus into predictable monthly or periodic income.',
    ),
    _QuizQuestion(
      question: 'Why does starting pension savings earlier help so much?',
      options: [
        'It removes the need for a bank account',
        'Compounding has more years to grow your money',
        'Retirement age automatically becomes 40',
        'Inflation stops completely',
      ],
      correctIndex: 1,
      explanation:
          'The longer your money stays invested, the more returns earn returns through compounding.',
    ),
    _QuizQuestion(
      question: 'Which document is commonly accepted as age proof?',
      options: [
        'Grocery receipt',
        'Movie ticket',
        'Electricity bill',
        'Birth certificate or 10th marksheet',
      ],
      correctIndex: 3,
      explanation:
          'A birth certificate, school leaving certificate, passport, or Aadhaar showing full DOB verifies age.',
    ),
  ];

  final Map<int, int> _selectedAnswers = <int, int>{};
  bool _submitted = false;

  int get _score {
    var total = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_selectedAnswers[i] == _questions[i].correctIndex) {
        total++;
      }
    }
    return total;
  }

  void _submitQuiz() {
    if (_selectedAnswers.length < _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please answer all questions to see your score.'),
        ),
      );
      return;
    }
    setState(() => _submitted = true);
    widget.onQuizCompleted?.call(_score, _questions.length);
  }

  void _retakeQuiz() {
    setState(() {
      _selectedAnswers.clear();
      _submitted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final score = _score;
    final percent = ((score / _questions.length) * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pension Quiz'),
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
                          Icons.quiz_outlined,
                          color: AppTheme.lightGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _submitted
                              ? 'Your Score: $score / ${_questions.length} ($percent%)'
                              : 'Test Your Knowledge',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _submitted
                          ? percent >= 80
                              ? 'Great job! You understand the pension basics very well.'
                              : 'Nice try! Review the highlighted answers below to learn more.'
                          : 'Answer all ${_questions.length} multiple-choice questions. Your score is calculated automatically.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.white.withValues(alpha: 0.85),
                        height: 1.45,
                      ),
                    ),
                    if (_submitted) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.lightGreen,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Correct: $score',
                              style: const TextStyle(
                                color: AppTheme.navy,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.shade100,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Incorrect: ${_questions.length - score}',
                              style: TextStyle(
                                color: Colors.red.shade900,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.lightGreen,
                          foregroundColor: AppTheme.navy,
                        ),
                        onPressed: _retakeQuiz,
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Retake Quiz'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            for (var qIndex = 0; qIndex < _questions.length; qIndex++) ...[
              _QuestionCard(
                number: qIndex + 1,
                question: _questions[qIndex],
                selectedIndex: _selectedAnswers[qIndex],
                submitted: _submitted,
                onSelect: _submitted
                    ? null
                    : (optionIndex) {
                        setState(() {
                          _selectedAnswers[qIndex] = optionIndex;
                        });
                      },
              ),
              const SizedBox(height: 12),
            ],
            if (!_submitted)
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submitQuiz,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Calculate Score'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.number,
    required this.question,
    required this.selectedIndex,
    required this.submitted,
    required this.onSelect,
  });

  final int number;
  final _QuizQuestion question;
  final int? selectedIndex;
  final bool submitted;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Q$number. ${question.question}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 10),
            for (var i = 0; i < question.options.length; i++) ...[
              Builder(
                builder: (context) {
                  final isSelected = selectedIndex == i;
                  final isCorrect = i == question.correctIndex;
                  Color? tileColor;
                  IconData icon = isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked;
                  Color iconColor =
                      isSelected ? colors.primary : colors.onSurfaceVariant;

                  if (submitted) {
                    if (isCorrect) {
                      tileColor = AppTheme.lightGreen.withValues(alpha: 0.35);
                      icon = Icons.check_circle;
                      iconColor = AppTheme.lightGreenDeep;
                    } else if (isSelected && !isCorrect) {
                      tileColor = Colors.red.withValues(alpha: 0.12);
                      icon = Icons.cancel;
                      iconColor = Colors.red.shade700;
                    }
                  } else if (isSelected) {
                    tileColor = colors.primaryContainer;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: onSelect == null ? null : () => onSelect!(i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: tileColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? colors.primary
                                : colors.outline.withValues(alpha: 0.6),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(icon, size: 20, color: iconColor),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                question.options[i],
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
            if (submitted) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: selectedIndex == question.correctIndex
                      ? AppTheme.lightGreen.withValues(alpha: 0.25)
                      : Colors.red.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedIndex == question.correctIndex
                          ? 'Correct answer!'
                          : 'Incorrect — Correct answer: ${question.options[question.correctIndex]}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: selectedIndex == question.correctIndex
                            ? AppTheme.lightGreenDeep
                            : Colors.red.shade800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      question.explanation,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurface,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

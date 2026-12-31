import 'package:material_ui/material_ui.dart';

import 'models/guide_data.dart';
import 'models/pension_plan.dart';
import 'screens/calculator_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/recent_guides_screen.dart';
import 'screens/topics_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/pension_storage.dart';
import 'theme/app_theme.dart';

class PensionaApp extends StatefulWidget {
  const PensionaApp({super.key});

  @override
  State<PensionaApp> createState() => _PensionaAppState();
}

class _PensionaAppState extends State<PensionaApp> {
  final PensionStorage _storage = PensionStorage();
  bool _showWelcome = true;
  int _selectedIndex = 0;
  List<PensionPlan> _plans = const [];
  final Set<String> _completedGuideIds = <String>{'t1'};
  final Set<String> _bookmarkedIds = <String>{'t1'};
  final List<GuideTopic> _recentGuides = <GuideTopic>[kGuideTopics.first];
  final List<int> _quizScores = <int>[];
  int _totalQuizQuestions = 6;
  double _textScale = 1.0;

  @override
  void initState() {
    super.initState();
    _loadLocalData();
  }

  Future<void> _loadLocalData() async {
    final loadedPlans = await _storage.loadPlans();
    final loadedBookmarks = await _storage.loadBookmarks();
    final loadedCompleted = await _storage.loadCompletedGuides();
    final loadedRecentIds = await _storage.loadRecentGuideIds();
    final loadedQuizScores = await _storage.loadQuizScores();

    final recentTopics = <GuideTopic>[];
    for (final id in loadedRecentIds) {
      for (final topic in kGuideTopics) {
        if (topic.id == id) {
          recentTopics.add(topic);
          break;
        }
      }
    }

    if (!mounted) return;
    setState(() {
      _plans = loadedPlans;
      _bookmarkedIds
        ..clear()
        ..addAll(loadedBookmarks);
      _completedGuideIds
        ..clear()
        ..addAll(loadedCompleted);
      _recentGuides
        ..clear()
        ..addAll(recentTopics);
      _quizScores
        ..clear()
        ..addAll(loadedQuizScores);
    });
  }

  Future<void> _savePlan(PensionPlan plan) async {
    await _storage.savePlan(plan);
    final loaded = await _storage.loadPlans();
    if (!mounted) return;
    setState(() => _plans = loaded);
  }

  void _openGuide(GuideTopic topic) {
    setState(() {
      _completedGuideIds.add(topic.id);
      _recentGuides.removeWhere((g) => g.id == topic.id);
      _recentGuides.insert(0, topic);
    });
    _storage.saveCompletedGuides(_completedGuideIds);
    _storage.saveRecentGuideIds(_recentGuides.map((g) => g.id).toList());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "${topic.title}" to Recently Viewed.')),
    );
  }

  void _toggleBookmark(GuideTopic topic) {
    final added = !_bookmarkedIds.contains(topic.id);
    setState(() {
      if (added) {
        _bookmarkedIds.add(topic.id);
      } else {
        _bookmarkedIds.remove(topic.id);
      }
    });
    _storage.saveBookmarks(_bookmarkedIds);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          added
              ? 'Bookmarked "${topic.title}".'
              : 'Removed "${topic.title}" from Saved Guides.',
        ),
      ),
    );
  }

  void _recordQuizScore(int score, int total) {
    setState(() {
      _quizScores.add(score);
      _totalQuizQuestions = total;
    });
    _storage.saveQuizScores(_quizScores);
  }

  void _openCalculator(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Pension Calculator')),
          body: CalculatorScreen(onSavePlan: _savePlan),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pensiona',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(_textScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _showWelcome
          ? WelcomeScreen(
              onGetStarted: () => setState(() => _showWelcome = false),
            )
          : Builder(
              builder: (context) {
                final screens = <Widget>[
                  DashboardScreen(
                    key: const ValueKey('home'),
                    latestPlan: _plans.isEmpty ? null : _plans.first,
                    savedCount: _plans.length,
                    completedCount: _completedGuideIds.length,
                    totalGuides: kGuideTopics.length,
                    recentGuides: _recentGuides,
                    savedGuides: kGuideTopics
                        .where((t) => _bookmarkedIds.contains(t.id))
                        .toList(),
                    onToggleBookmark: _toggleBookmark,
                    onQuizCompleted: _recordQuizScore,
                    textScale: _textScale,
                    onTextScaleChanged: (value) =>
                        setState(() => _textScale = value),
                    onCalculate: () => _openCalculator(context),
                    onOpenCategories: () => setState(() => _selectedIndex = 1),
                    onOpenTopics: () => setState(() => _selectedIndex = 2),
                    onOpenProgress: () => setState(() => _selectedIndex = 3),
                    onOpenRecent: () => setState(() => _selectedIndex = 4),
                    onOpenGuide: _openGuide,
                  ),
                  CategoriesScreen(
                    key: const ValueKey('categories'),
                    onSelectCategory: () => setState(() => _selectedIndex = 2),
                  ),
                  TopicsScreen(
                    key: const ValueKey('topics'),
                    completedIds: _completedGuideIds,
                    bookmarkedIds: _bookmarkedIds,
                    onOpenGuide: _openGuide,
                    onToggleBookmark: _toggleBookmark,
                  ),
                  ProgressScreen(
                    key: const ValueKey('progress'),
                    completedIds: _completedGuideIds,
                    quizScores: _quizScores,
                    totalQuizQuestions: _totalQuizQuestions,
                    recentGuides: _recentGuides,
                    onContinueLearning: () =>
                        setState(() => _selectedIndex = 2),
                  ),
                  RecentGuidesScreen(
                    key: const ValueKey('recent'),
                    recentGuides: _recentGuides,
                    onBrowseTopics: () => setState(() => _selectedIndex = 2),
                  ),
                ];

                return Scaffold(
                  body: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: screens[_selectedIndex],
                  ),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) =>
                        setState(() => _selectedIndex = index),
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.category_outlined),
                        selectedIcon: Icon(Icons.category),
                        label: 'Categories',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.local_fire_department_outlined),
                        selectedIcon: Icon(Icons.local_fire_department),
                        label: 'Topics',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.insights_outlined),
                        selectedIcon: Icon(Icons.insights),
                        label: 'Progress',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.history_outlined),
                        selectedIcon: Icon(Icons.history),
                        label: 'Recent',
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

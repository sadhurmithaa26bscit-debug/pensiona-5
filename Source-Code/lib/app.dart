import 'package:material_ui/material_ui.dart';

import 'models/pension_plan.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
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

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    final loaded = await _storage.loadPlans();
    if (!mounted) return;
    setState(() => _plans = loaded);
  }

  Future<void> _savePlan(PensionPlan plan) async {
    await _storage.savePlan(plan);
    await _loadPlans();
  }

  Future<void> _deletePlan(String id) async {
    await _storage.deletePlan(id);
    await _loadPlans();
  }

  Future<void> _clearAll() async {
    await _storage.clearAll();
    await _loadPlans();
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        latestPlan: _plans.isEmpty ? null : _plans.first,
        savedCount: _plans.length,
        onCalculate: () => setState(() => _selectedIndex = 1),
        onOpenHistory: () => setState(() => _selectedIndex = 2),
      ),
      CalculatorScreen(onSavePlan: _savePlan),
      HistoryScreen(
        plans: _plans,
        onDeletePlan: _deletePlan,
        onClearAll: _clearAll,
      ),
      const GuideScreen(),
    ];

    return MaterialApp(
      title: 'Pensiona',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: _showWelcome
          ? WelcomeScreen(
              onGetStarted: () => setState(() => _showWelcome = false),
            )
          : Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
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
                    icon: Icon(Icons.calculate_outlined),
                    selectedIcon: Icon(Icons.calculate),
                    label: 'Calculate',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.history_outlined),
                    selectedIcon: Icon(Icons.history),
                    label: 'History',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.menu_book_outlined),
                    selectedIcon: Icon(Icons.menu_book),
                    label: 'Guide',
                  ),
                ],
              ),
            ),
    );
  }
}

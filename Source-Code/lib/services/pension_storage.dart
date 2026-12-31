import 'package:shared_preferences/shared_preferences.dart';

import '../models/pension_plan.dart';

class PensionStorage {
  static const _plansKey = 'pensiona_saved_plans_v1';
  static const _bookmarksKey = 'pensiona_bookmarks_v1';
  static const _completedKey = 'pensiona_completed_guides_v1';
  static const _recentKey = 'pensiona_recent_guides_v1';
  static const _quizScoresKey = 'pensiona_quiz_scores_v1';
  static const _guideReminderKey = 'pensiona_guide_reminder_v1';
  static const _quizReminderKey = 'pensiona_quiz_reminder_v1';
  static const _reminderTimeKey = 'pensiona_reminder_time_v1';

  Future<List<PensionPlan>> loadPlans() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_plansKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    try {
      return PensionPlan.decodeList(raw);
    } catch (_) {
      return const [];
    }
  }

  Future<void> savePlan(PensionPlan plan) async {
    final existing = await loadPlans();
    final updated = [plan, ...existing];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_plansKey, PensionPlan.encodeList(updated));
  }

  Future<void> deletePlan(String id) async {
    final existing = await loadPlans();
    final updated = existing.where((p) => p.id != id).toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_plansKey, PensionPlan.encodeList(updated));
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_plansKey);
  }

  Future<Set<String>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_bookmarksKey);
    return list == null ? <String>{'t1'} : list.toSet();
  }

  Future<void> saveBookmarks(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, ids.toList());
  }

  Future<Set<String>> loadCompletedGuides() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedKey);
    return list == null ? <String>{'t1'} : list.toSet();
  }

  Future<void> saveCompletedGuides(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedKey, ids.toList());
  }

  Future<List<String>> loadRecentGuideIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_recentKey) ?? const ['t1'];
  }

  Future<void> saveRecentGuideIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_recentKey, ids);
  }

  Future<List<int>> loadQuizScores() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_quizScoresKey) ?? const [];
    return raw.map((e) => int.tryParse(e) ?? 0).toList();
  }

  Future<void> saveQuizScores(List<int> scores) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _quizScoresKey,
      scores.map((s) => s.toString()).toList(),
    );
  }

  Future<({bool guideReminder, bool quizReminder, String reminderTime})>
      loadReminders() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      guideReminder: prefs.getBool(_guideReminderKey) ?? false,
      quizReminder: prefs.getBool(_quizReminderKey) ?? false,
      reminderTime: prefs.getString(_reminderTimeKey) ?? 'Evening (7:00 PM)',
    );
  }

  Future<void> saveReminders({
    required bool guideReminder,
    required bool quizReminder,
    required String reminderTime,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_guideReminderKey, guideReminder);
    await prefs.setBool(_quizReminderKey, quizReminder);
    await prefs.setString(_reminderTimeKey, reminderTime);
  }
}

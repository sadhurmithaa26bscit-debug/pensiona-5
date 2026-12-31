import 'package:shared_preferences/shared_preferences.dart';

import '../models/pension_plan.dart';

class PensionStorage {
  static const _plansKey = 'pensiona_saved_plans_v1';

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
}

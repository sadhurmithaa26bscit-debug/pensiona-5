import 'dart:convert';
import 'dart:math';

class PensionPlan {
  const PensionPlan({
    required this.id,
    required this.label,
    required this.currentAge,
    required this.retirementAge,
    required this.monthlyContribution,
    required this.existingSavings,
    required this.annualReturnRate,
    required this.annuityRate,
    required this.createdAt,
  });

  final String id;
  final String label;
  final int currentAge;
  final int retirementAge;
  final double monthlyContribution;
  final double existingSavings;
  final double annualReturnRate;
  final double annuityRate;
  final DateTime createdAt;

  int get yearsToRetire => max(1, retirementAge - currentAge);

  double get totalInvested =>
      existingSavings + (monthlyContribution * 12 * yearsToRetire);

  double get projectedCorpus {
    final months = yearsToRetire * 12;
    final monthlyRate = (annualReturnRate / 100) / 12;
    if (monthlyRate <= 0) {
      return existingSavings + (monthlyContribution * months);
    }
    final growth = pow(1 + monthlyRate, months).toDouble();
    final fvSavings = existingSavings * growth;
    final fvContrib = monthlyContribution * ((growth - 1) / monthlyRate);
    return fvSavings + fvContrib;
  }

  double get estimatedInterestEarned =>
      max(0, projectedCorpus - totalInvested);

  double get estimatedMonthlyPension =>
      (projectedCorpus * (annuityRate / 100)) / 12;

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'currentAge': currentAge,
        'retirementAge': retirementAge,
        'monthlyContribution': monthlyContribution,
        'existingSavings': existingSavings,
        'annualReturnRate': annualReturnRate,
        'annuityRate': annuityRate,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PensionPlan.fromJson(Map<String, dynamic> json) => PensionPlan(
        id: json['id'] as String,
        label: json['label'] as String? ?? 'Saved Plan',
        currentAge: (json['currentAge'] as num).toInt(),
        retirementAge: (json['retirementAge'] as num).toInt(),
        monthlyContribution: (json['monthlyContribution'] as num).toDouble(),
        existingSavings: (json['existingSavings'] as num).toDouble(),
        annualReturnRate: (json['annualReturnRate'] as num).toDouble(),
        annuityRate: (json['annuityRate'] as num).toDouble(),
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );

  static String encodeList(List<PensionPlan> plans) =>
      jsonEncode(plans.map((p) => p.toJson()).toList());

  static List<PensionPlan> decodeList(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => PensionPlan.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

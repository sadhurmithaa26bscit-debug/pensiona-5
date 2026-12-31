import 'package:material_ui/material_ui.dart';

class PensionCategory {
  const PensionCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.topicCount,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final int topicCount;
}

class GuideTopic {
  const GuideTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.readMinutes,
    required this.summary,
    required this.isPopular,
  });

  final String id;
  final String title;
  final String category;
  final int readMinutes;
  final String summary;
  final bool isPopular;
}

const kPensionCategories = <PensionCategory>[
  PensionCategory(
    id: 'govt',
    title: 'Government Pension',
    subtitle: 'State and central civil service pension schemes and rules.',
    icon: Icons.account_balance_outlined,
    topicCount: 6,
  ),
  PensionCategory(
    id: 'private',
    title: 'Private Pension',
    subtitle: 'Employer-sponsored plans, EPF, and corporate retirement funds.',
    icon: Icons.business_center_outlined,
    topicCount: 5,
  ),
  PensionCategory(
    id: 'planning',
    title: 'Retirement Planning',
    subtitle: 'Corpus estimation, inflation protection, and savings strategy.',
    icon: Icons.savings_outlined,
    topicCount: 7,
  ),
  PensionCategory(
    id: 'family',
    title: 'Family Pension',
    subtitle: 'Survivor benefits, nominee rights, and dependent claims.',
    icon: Icons.family_restroom_outlined,
    topicCount: 4,
  ),
  PensionCategory(
    id: 'disability',
    title: 'Disability Pension',
    subtitle: 'Eligibility, medical documentation, and payout support.',
    icon: Icons.accessible_outlined,
    topicCount: 4,
  ),
  PensionCategory(
    id: 'nps',
    title: 'National Pension Scheme',
    subtitle: 'Tier I and Tier II accounts, asset allocation, and tax benefits.',
    icon: Icons.shield_outlined,
    topicCount: 6,
  ),
];

const kGuideTopics = <GuideTopic>[
  GuideTopic(
    id: 't1',
    title: 'How Compounding Grows Your Corpus',
    category: 'National Pension System',
    readMinutes: 4,
    summary: 'See why starting five years earlier makes a major difference at retirement.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't2',
    title: 'Choosing Between Tier I and Tier II',
    category: 'National Pension System',
    readMinutes: 5,
    summary: 'Compare lock-in rules, tax deductions, and withdrawal flexibility.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't3',
    title: 'EPF vs PPF: Which Fits You Best?',
    category: 'EPF & PPF',
    readMinutes: 4,
    summary: 'Understand eligibility, interest rates, and maturity rules side by side.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't4',
    title: 'Immediate vs Deferred Annuities',
    category: 'Annuity Plans',
    readMinutes: 3,
    summary: 'Pick the right payout timing based on your retirement age and needs.',
    isPopular: false,
  ),
  GuideTopic(
    id: 't5',
    title: 'Building an Inflation-Proof Pension',
    category: 'Senior Citizen Schemes',
    readMinutes: 6,
    summary: 'Step up contributions annually and diversify income streams safely.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't6',
    title: 'Nomination & Beneficiary Checklist',
    category: 'EPF & PPF',
    readMinutes: 3,
    summary: 'Keep nominee details up to date across every retirement account.',
    isPopular: false,
  ),
];

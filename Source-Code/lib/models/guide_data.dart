import 'package:material_ui/material_ui.dart';

class PensionCategory {
  const PensionCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.topicCount,
    required this.overview,
    required this.whoIsItFor,
    required this.keyPoints,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final int topicCount;
  final String overview;
  final String whoIsItFor;
  final List<String> keyPoints;
}

class GuideTopic {
  const GuideTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.readMinutes,
    required this.summary,
    required this.realLifeExample,
    required this.isPopular,
  });

  final String id;
  final String title;
  final String category;
  final int readMinutes;
  final String summary;
  final String realLifeExample;
  final bool isPopular;
}

const kPensionCategories = <PensionCategory>[
  PensionCategory(
    id: 'govt',
    title: 'Government Pension',
    subtitle: 'State and central civil service pension schemes and rules.',
    icon: Icons.account_balance_outlined,
    topicCount: 6,
    overview:
        'A government pension is a regular monthly payment given to eligible government employees after they retire. It helps replace part of your salary so you can cover everyday living costs with peace of mind.',
    whoIsItFor:
        'Central and state government employees, teachers, railway staff, and public-sector workers who meet the required service years.',
    keyPoints: [
      'Paid every month for life after retirement.',
      'Often includes cost-of-living adjustments (dearness relief).',
      'Requires minimum years of qualifying service.',
    ],
  ),
  PensionCategory(
    id: 'private',
    title: 'Private Pension',
    subtitle: 'Employer-sponsored plans, EPF, and corporate retirement funds.',
    icon: Icons.business_center_outlined,
    topicCount: 5,
    overview:
        'A private pension is a retirement savings plan offered by private employers or financial institutions. You and sometimes your employer contribute money each month, which grows over time until you retire.',
    whoIsItFor:
        'Salaried employees in private companies, startups, and anyone saving through employer provident funds or personal pension plans.',
    keyPoints: [
      'Grows through regular monthly savings plus interest or returns.',
      'Can often be transferred when you change jobs.',
      'Check fees, lock-in rules, and employer matching.',
    ],
  ),
  PensionCategory(
    id: 'planning',
    title: 'Retirement Planning',
    subtitle: 'Corpus estimation, inflation protection, and savings strategy.',
    icon: Icons.savings_outlined,
    topicCount: 7,
    overview:
        'Retirement planning means deciding how much money you will need after you stop working and building a simple step-by-step plan to save it. Starting early lets compounding do most of the heavy lifting.',
    whoIsItFor:
        'Everyone—from students and first-job earners to people in their 40s and 50s preparing for retirement.',
    keyPoints: [
      'Estimate monthly expenses after retirement, including healthcare.',
      'Account for inflation so prices do not shrink your savings.',
      'Review and increase your monthly contribution every year.',
    ],
  ),
  PensionCategory(
    id: 'family',
    title: 'Family Pension',
    subtitle: 'Survivor benefits, nominee rights, and dependent claims.',
    icon: Icons.family_restroom_outlined,
    topicCount: 4,
    overview:
        'A family pension is financial support paid to the spouse or eligible dependents if a pensioner or employee passes away. It protects the family by keeping regular income flowing during a difficult time.',
    whoIsItFor:
        'Spouses, dependent children, and eligible parents of government or covered employees who have registered nominees.',
    keyPoints: [
      'Always keep your nominee details updated in every account.',
      'Requires a death certificate and simple claim paperwork.',
      'Helps dependents manage household bills without sudden hardship.',
    ],
  ),
  PensionCategory(
    id: 'disability',
    title: 'Disability Pension',
    subtitle: 'Eligibility, medical documentation, and payout support.',
    icon: Icons.accessible_outlined,
    topicCount: 4,
    overview:
        'A disability pension provides monthly financial help to workers who can no longer do their job due to a serious injury or long-term health condition. It gives steady income when working is no longer possible.',
    whoIsItFor:
        'Eligible employees or service members who have a certified permanent or long-term disability that affects their ability to earn.',
    keyPoints: [
      'Requires official medical certification and service records.',
      'Payout amount depends on the level of disability and scheme rules.',
      'Keep copies of medical reports and claim submissions safely.',
    ],
  ),
  PensionCategory(
    id: 'nps',
    title: 'National Pension Scheme',
    subtitle: 'Tier I and Tier II accounts, asset allocation, and tax benefits.',
    icon: Icons.shield_outlined,
    topicCount: 6,
    overview:
        'The National Pension Scheme (NPS) is a government-backed, low-cost retirement savings program. Your money is invested across equity and bonds so it can grow over time into a retirement corpus and monthly pension.',
    whoIsItFor:
        'Salaried employees, self-employed workers, and anyone who wants a flexible, tax-friendly retirement account.',
    keyPoints: [
      'Tier I is the main retirement account with tax benefits.',
      'Tier II is optional and allows more flexible withdrawals.',
      'At retirement, part can be withdrawn and part buys a pension annuity.',
    ],
  ),
];

const kGuideTopics = <GuideTopic>[
  GuideTopic(
    id: 't1',
    title: 'How Compounding Grows Your Corpus',
    category: 'National Pension System',
    readMinutes: 4,
    summary: 'See why starting five years earlier makes a major difference at retirement.',
    realLifeExample:
        'Ananya starts saving ₹3,000/month at age 25, while Ravi starts saving the same amount at age 35. By age 60 (at 8% return), Ananya builds more than double Ravi’s corpus simply because her money had 10 extra years to grow.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't2',
    title: 'Choosing Between Tier I and Tier II',
    category: 'National Pension System',
    readMinutes: 5,
    summary: 'Compare lock-in rules, tax deductions, and withdrawal flexibility.',
    realLifeExample:
        'Karthik puts his long-term retirement money into Tier I to claim tax savings and keep it locked until 60. He uses Tier II for a separate emergency cushion he can withdraw anytime.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't3',
    title: 'EPF vs PPF: Which Fits You Best?',
    category: 'EPF & PPF',
    readMinutes: 4,
    summary: 'Understand eligibility, interest rates, and maturity rules side by side.',
    realLifeExample:
        'Meera works at a private firm, so her employer matches her monthly EPF contribution automatically. Her brother Arun is a freelancer, so he opens a PPF account on his own to build safe, tax-free savings.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't4',
    title: 'Immediate vs Deferred Annuities',
    category: 'Annuity Plans',
    readMinutes: 3,
    summary: 'Pick the right payout timing based on your retirement age and needs.',
    realLifeExample:
        'Mr. Sharma retires at 60 and buys an immediate annuity so his monthly pension starts next month. Ms. Nair is 52 and buys a deferred annuity so her payouts begin only when she turns 60.',
    isPopular: false,
  ),
  GuideTopic(
    id: 't5',
    title: 'Building an Inflation-Proof Pension',
    category: 'Senior Citizen Schemes',
    readMinutes: 6,
    summary: 'Step up contributions annually and diversify income streams safely.',
    realLifeExample:
        'If a family spends ₹25,000/month today, rising prices mean the same lifestyle could cost much more in 20 years. Priya increases her monthly pension saving by 5–10% every year when she gets a salary hike.',
    isPopular: true,
  ),
  GuideTopic(
    id: 't6',
    title: 'Nomination & Beneficiary Checklist',
    category: 'EPF & PPF',
    readMinutes: 3,
    summary: 'Keep nominee details up to date across every retirement account.',
    realLifeExample:
        'After getting married, Suresh updates his spouse as the nominee in both his EPF and NPS accounts. This ensures his family can claim the funds quickly without legal delays if anything happens to him.',
    isPopular: false,
  ),
];

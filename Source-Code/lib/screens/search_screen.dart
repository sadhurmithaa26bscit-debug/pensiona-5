import 'package:material_ui/material_ui.dart';

import '../models/guide_data.dart';
import '../theme/app_theme.dart';

class _SearchItem {
  const _SearchItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.searchableText,
    required this.icon,
  });

  final String type;
  final String title;
  final String subtitle;
  final String searchableText;
  final IconData icon;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  static const _glossary = [
    (
      'Pension',
      'A regular income paid to you after you stop working, usually every month.',
    ),
    (
      'Retirement',
      'The stage of life when you leave your full-time job and rely on savings and pension.',
    ),
    (
      'Contribution',
      'Money you and sometimes your employer put into a pension account regularly.',
    ),
    (
      'Beneficiary',
      'The person legally entitled to receive benefits from a pension account.',
    ),
    (
      'Nominee',
      'The person you name in account records to receive funds if something happens to you.',
    ),
    (
      'Annuity',
      'A plan that turns a lump sum into regular guaranteed payments for life or a fixed period.',
    ),
    (
      'Monthly Payout',
      'The amount of pension money deposited into your bank account every month.',
    ),
  ];

  late final List<_SearchItem> _allItems = _buildIndex();

  List<_SearchItem> _buildIndex() {
    final items = <_SearchItem>[];
    for (final cat in kPensionCategories) {
      items.add(
        _SearchItem(
          type: 'Category',
          title: cat.title,
          subtitle: cat.overview,
          searchableText:
              '${cat.title} ${cat.subtitle} ${cat.overview} ${cat.whoIsItFor} ${cat.keyPoints.join(' ')}'
                  .toLowerCase(),
          icon: cat.icon,
        ),
      );
    }
    for (final topic in kGuideTopics) {
      items.add(
        _SearchItem(
          type: 'Topic',
          title: topic.title,
          subtitle: '${topic.summary}\nExample: ${topic.realLifeExample}',
          searchableText:
              '${topic.title} ${topic.category} ${topic.summary} ${topic.realLifeExample}'
                  .toLowerCase(),
          icon: Icons.article_outlined,
        ),
      );
    }
    for (final entry in _glossary) {
      items.add(
        _SearchItem(
          type: 'Glossary',
          title: entry.$1,
          subtitle: entry.$2,
          searchableText: '${entry.$1} ${entry.$2}'.toLowerCase(),
          icon: Icons.menu_book_outlined,
        ),
      );
    }
    return items;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final trimmed = _query.trim().toLowerCase();
    final results = trimmed.isEmpty
        ? _allItems
        : _allItems
            .where((item) => item.searchableText.contains(trimmed))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Pensiona'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: TextField(
                controller: _controller,
                autofocus: true,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search categories, topics, glossary...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${results.length} result(s)',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 48,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No matching results',
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try searching for NPS, annuity, nominee, or EPF.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(20),
                      itemCount: results.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = results[index];
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppTheme.navy,
                                  child: Icon(
                                    item.icon,
                                    color: AppTheme.lightGreen,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.lightGreen,
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          item.type,
                                          style: const TextStyle(
                                            color: AppTheme.navy,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.title,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: colors.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.subtitle,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          color: colors.onSurfaceVariant,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

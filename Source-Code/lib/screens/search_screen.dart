import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/glossary_term.dart';
import '../models/landslide_category.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'category_detail_screen.dart';
import 'term_detail_screen.dart';

enum _SearchResultType { term, guide, topic }

class _SearchResult {
  const _SearchResult({
    required this.title,
    required this.subtitle,
    required this.type,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final _SearchResultType type;
  final Color color;
  final VoidCallback onTap;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  late String _query;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _controller = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchResult> _buildResults(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = <_SearchResult>[];

    // 1. Glossary terms
    for (final term in glossaryTerms) {
      final matches = q.isEmpty ||
          term.term.toLowerCase().contains(q) ||
          term.shortMeaning.toLowerCase().contains(q) ||
          term.detailedExplanation.toLowerCase().contains(q) ||
          term.category.toLowerCase().contains(q);
      if (matches) {
        results.add(
          _SearchResult(
            title: term.term,
            subtitle: term.shortMeaning,
            type: _SearchResultType.term,
            color: term.color,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TermDetailScreen(term: term),
              ),
            ),
          ),
        );
      }
    }

    // 2. Landslide guides / categories & their topics
    for (final category in landslideCategories) {
      final catMatches = q.isEmpty ||
          category.title.toLowerCase().contains(q) ||
          category.subtitle.toLowerCase().contains(q);
      if (catMatches) {
        results.add(
          _SearchResult(
            title: category.title,
            subtitle: category.subtitle,
            type: _SearchResultType.guide,
            color: category.accentColor,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CategoryDetailScreen(category: category),
              ),
            ),
          ),
        );
      }

      if (q.isNotEmpty) {
        for (final topic in category.topics) {
          if (topic.title.toLowerCase().contains(q) ||
              topic.detail.toLowerCase().contains(q)) {
            results.add(
              _SearchResult(
                title: topic.title,
                subtitle: '${category.title} • ${topic.detail}',
                type: _SearchResultType.topic,
                color: category.accentColor,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CategoryDetailScreen(category: category),
                  ),
                ),
              ),
            );
          }
        }
      }
    }

    return results;
  }

  IconData _iconFor(_SearchResultType type) {
    switch (type) {
      case _SearchResultType.term:
        return Icons.auto_stories_outlined;
      case _SearchResultType.guide:
        return Icons.menu_book_rounded;
      case _SearchResultType.topic:
        return Icons.lightbulb_outline_rounded;
    }
  }

  String _badgeFor(_SearchResultType type) {
    switch (type) {
      case _SearchResultType.term:
        return 'TERM';
      case _SearchResultType.guide:
        return 'GUIDE';
      case _SearchResultType.topic:
        return 'TOPIC';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _buildResults(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search SlopeSafe',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _controller,
                  autofocus: true,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search terms, topics, or guides...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _controller.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: theme.colorScheme.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                if (results.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppConstants.spaceXl,
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 56,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: AppConstants.spaceSm),
                          Text(
                            'No results found',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spaceXs),
                          Text(
                            'Try another keyword like "crack", "rain", "debris", or "evacuation".',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  Text(
                    '${results.length} matching ${results.length == 1 ? 'result' : 'results'}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: SafetyColors.primarySlate,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  for (final item in results) ...[
                    SafetyStatusCard(
                      title: item.title,
                      subtitle: item.subtitle,
                      icon: _iconFor(item.type),
                      accentColor: item.color,
                      badgeText: _badgeFor(item.type),
                      onTap: item.onTap,
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                  ],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

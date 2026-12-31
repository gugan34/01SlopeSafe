import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/glossary_term.dart';
import '../models/landslide_category.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'category_detail_screen.dart';
import 'term_detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  Set<String> _savedTermNames = {};
  Set<String> _savedGuideIds = {};

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final terms = await PreferencesService.getSavedTerms();
    final guides = await PreferencesService.getSavedGuides();
    if (!mounted) return;
    setState(() {
      _savedTermNames = terms;
      _savedGuideIds = guides;
    });
  }

  Future<void> _removeTerm(String term) async {
    await PreferencesService.toggleSavedTerm(term);
    await _loadBookmarks();
  }

  Future<void> _removeGuide(String id) async {
    await PreferencesService.toggleSavedGuide(id);
    await _loadBookmarks();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final savedTerms = glossaryTerms
        .where((t) => _savedTermNames.contains(t.term))
        .toList();
    final savedGuides = landslideCategories
        .where((c) => _savedGuideIds.contains(c.id))
        .toList();
    final isEmpty = savedTerms.isEmpty && savedGuides.isEmpty;

    return RefreshIndicator(
      onRefresh: _loadBookmarks,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Saved',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh_rounded),
                      tooltip: 'Refresh bookmarks',
                      onPressed: _loadBookmarks,
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Bookmarked terms and guides stored offline on your device.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                if (isEmpty)
                  const SafetyStatusCard(
                    title: 'No Saved Bookmarks Yet',
                    subtitle:
                        'Tap the bookmark icon on any term or guide to save it here.',
                    icon: Icons.bookmark_border_rounded,
                    accentColor: SafetyColors.accentAmber,
                  ),
                if (savedTerms.isNotEmpty) ...[
                  Text(
                    'Saved Terms (${savedTerms.length})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  for (final term in savedTerms) ...[
                    Row(
                      children: [
                        Expanded(
                          child: SafetyStatusCard(
                            title: term.term,
                            subtitle: term.shortMeaning,
                            icon: Icons.auto_stories_outlined,
                            accentColor: term.color,
                            badgeText: 'TERM',
                            onTap: () async {
                              await Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => TermDetailScreen(term: term),
                                ),
                              );
                              _loadBookmarks();
                            },
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.bookmark_remove_outlined),
                          tooltip: 'Remove bookmark',
                          onPressed: () => _removeTerm(term.term),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                  ],
                ],
                if (savedGuides.isNotEmpty) ...[
                  const SizedBox(height: AppConstants.spaceMd),
                  Text(
                    'Saved Guides (${savedGuides.length})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  for (final guide in savedGuides) ...[
                    Row(
                      children: [
                        Expanded(
                          child: SafetyStatusCard(
                            title: guide.title,
                            subtitle: guide.subtitle,
                            icon: guide.icon,
                            accentColor: guide.accentColor,
                            badgeText: 'GUIDE',
                            onTap: () async {
                              await Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      CategoryDetailScreen(category: guide),
                                ),
                              );
                              _loadBookmarks();
                            },
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.bookmark_remove_outlined),
                          tooltip: 'Remove bookmark',
                          onPressed: () => _removeGuide(guide.id),
                        ),
                      ],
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

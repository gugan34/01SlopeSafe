import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/landslide_category.dart';
import '../services/preferences_service.dart';
import '../widgets/safety_status_card.dart';

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({
    super.key,
    required this.category,
  });

  final LandslideCategory category;

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _loadSavedState();
  }

  Future<void> _loadSavedState() async {
    final saved = await PreferencesService.getSavedGuides();
    await PreferencesService.markTopicCompleted(widget.category.id);
    if (!mounted) return;
    setState(() => _isSaved = saved.contains(widget.category.id));
  }

  Future<void> _toggleSave() async {
    final isNowSaved =
        await PreferencesService.toggleSavedGuide(widget.category.id);
    if (!mounted) return;
    setState(() => _isSaved = isNowSaved);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isNowSaved
              ? 'Saved "${widget.category.title}" to bookmarks.'
              : 'Removed "${widget.category.title}" from bookmarks.',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = widget.category;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          category.title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: _isSaved ? category.accentColor : null,
            ),
            tooltip: _isSaved ? 'Remove bookmark' : 'Save guide',
            onPressed: _toggleSave,
          ),
        ],
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  decoration: BoxDecoration(
                    color: category.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: category.accentColor.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(category.icon, size: 40, color: category.accentColor),
                      const SizedBox(width: AppConstants.spaceMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: AppConstants.spaceXs),
                            Text(
                              category.subtitle,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Text(
                  'Key Safety Points',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                for (final topic in category.topics) ...[
                  SafetyStatusCard(
                    title: topic.title,
                    subtitle: topic.detail,
                    icon: Icons.check_circle_outline_rounded,
                    accentColor: category.accentColor,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/glossary_term.dart';
import '../services/preferences_service.dart';
import '../widgets/safety_status_card.dart';
import 'real_life_examples_screen.dart';

class TermDetailScreen extends StatefulWidget {
  const TermDetailScreen({super.key, required this.term});

  final GlossaryTerm term;

  @override
  State<TermDetailScreen> createState() => _TermDetailScreenState();
}

class _TermDetailScreenState extends State<TermDetailScreen> {
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _loadSavedState();
  }

  Future<void> _loadSavedState() async {
    final saved = await PreferencesService.getSavedTerms();
    if (!mounted) return;
    setState(() => _isSaved = saved.contains(widget.term.term));
  }

  Future<void> _toggleSave() async {
    final isNowSaved = await PreferencesService.toggleSavedTerm(widget.term.term);
    if (!mounted) return;
    setState(() => _isSaved = isNowSaved);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isNowSaved
              ? 'Saved "${widget.term.term}" for quick reference.'
              : 'Removed "${widget.term.term}" from saved terms.',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = widget.term;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          item.term,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: _isSaved ? item.color : null,
            ),
            tooltip: _isSaved ? 'Remove from saved' : 'Save term',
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
                // Header card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  decoration: BoxDecoration(
                    color: item.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: item.color.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Chip(
                        label: Text(item.category),
                        backgroundColor: item.color.withValues(alpha: 0.16),
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      Text(
                        item.term,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceXs),
                      Text(
                        item.shortMeaning,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: item.color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                SafetyStatusCard(
                  title: 'Simple Explanation',
                  subtitle: item.detailedExplanation,
                  icon: Icons.menu_book_rounded,
                  accentColor: item.color,
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Real-Life Example',
                  subtitle: item.realLifeExample,
                  icon: Icons.public_rounded,
                  accentColor: theme.colorScheme.primary,
                  badgeText: 'MORE',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          RealLifeExamplesScreen(filterTag: item.term),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Safety Tip',
                  subtitle: item.safetyTip,
                  icon: Icons.shield_outlined,
                  accentColor: item.color,
                ),
                const SizedBox(height: AppConstants.spaceLg),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _toggleSave,
                    icon: Icon(
                      _isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_add_outlined,
                    ),
                    label: Text(_isSaved ? 'Saved' : 'Save Term'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

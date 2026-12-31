import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/glossary_term.dart';
import '../widgets/safety_status_card.dart';

class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  void _showTermDetail(BuildContext context, GlossaryTerm item) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spaceLg,
            0,
            AppConstants.spaceLg,
            AppConstants.spaceLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.term,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Chip(
                    label: Text(item.category),
                    backgroundColor: item.color.withValues(alpha: 0.12),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                item.shortMeaning,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: item.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Text(
                item.detailedExplanation,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, color: item.color, size: 20),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        item.safetyTip,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final q = _query.trim().toLowerCase();
    final terms = q.isEmpty
        ? glossaryTerms
        : glossaryTerms
            .where((t) =>
                t.term.toLowerCase().contains(q) ||
                t.shortMeaning.toLowerCase().contains(q) ||
                t.category.toLowerCase().contains(q))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Landslide Glossary',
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
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search terms...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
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
                if (terms.isEmpty)
                  Text(
                    'No matching glossary terms found.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  for (final item in terms) ...[
                    SafetyStatusCard(
                      title: item.term,
                      subtitle: item.shortMeaning,
                      icon: Icons.menu_book_outlined,
                      accentColor: item.color,
                      badgeText: item.category.toUpperCase(),
                      onTap: () => _showTermDetail(context, item),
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

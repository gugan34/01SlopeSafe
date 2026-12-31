import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/glossary_term.dart';
import '../widgets/safety_status_card.dart';
import 'term_detail_screen.dart';

class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  void _openTermDetail(BuildContext context, GlossaryTerm item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TermDetailScreen(term: item),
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
                      onTap: () => _openTermDetail(context, item),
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

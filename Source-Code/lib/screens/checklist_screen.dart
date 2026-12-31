import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class _ChecklistItem {
  const _ChecklistItem({
    required this.id,
    required this.title,
    required this.category,
  });

  final String id;
  final String title;
  final String category;
}

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  static const String _prefsKey = 'preparedness_checklist_done';

  static const _items = [
    _ChecklistItem(
      id: 'kit_water',
      title: 'Pack 3-day supply of water and dry food',
      category: 'Emergency Kit',
    ),
    _ChecklistItem(
      id: 'kit_tools',
      title: 'Include flashlight, batteries, whistle, and first-aid kit',
      category: 'Emergency Kit',
    ),
    _ChecklistItem(
      id: 'comm_contacts',
      title: 'Save emergency numbers (112, 1070, 108) on every phone',
      category: 'Communication Plan',
    ),
    _ChecklistItem(
      id: 'comm_family',
      title: 'Share an out-of-area contact with all family members',
      category: 'Communication Plan',
    ),
    _ChecklistItem(
      id: 'route_two',
      title: 'Map two evacuation routes away from steep slopes',
      category: 'Evacuation Routes',
    ),
    _ChecklistItem(
      id: 'meeting_points',
      title: 'Agree on safe meeting points near home and further away',
      category: 'Safe Meeting Points',
    ),
    _ChecklistItem(
      id: 'docs_bag',
      title: 'Keep IDs, insurance, and medical records in a waterproof bag',
      category: 'Important Documents',
    ),
  ];

  Set<String> _completed = {};

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey) ?? const [];
    if (!mounted) return;
    setState(() => _completed = saved.toSet());
  }

  Future<void> _toggleItem(String id, bool checked) async {
    setState(() {
      if (checked) {
        _completed.add(id);
      } else {
        _completed.remove(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, _completed.toList());
  }

  Future<void> _resetChecklist() async {
    setState(() => _completed.clear());
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _items.length;
    final done = _completed.length;
    final progress = total == 0 ? 0.0 : done / total;
    final percent = (progress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Preparedness Checklist',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (done > 0)
            TextButton(
              onPressed: _resetChecklist,
              child: const Text('Reset'),
            ),
        ],
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spaceMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Completion Progress',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '$percent%',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: SafetyColors.riskSafe,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spaceSm),
                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          color: SafetyColors.riskSafe,
                          backgroundColor:
                              SafetyColors.riskSafe.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        const SizedBox(height: AppConstants.spaceXs),
                        Text(
                          '$done of $total items completed',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                for (final item in _items) ...[
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: CheckboxListTile(
                      value: _completed.contains(item.id),
                      onChanged: (val) => _toggleItem(item.id, val ?? false),
                      activeColor: SafetyColors.riskSafe,
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration: _completed.contains(item.id)
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(item.category),
                    ),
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

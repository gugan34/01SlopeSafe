import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/responsive.dart';
import '../models/daily_tip.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'emergency_quick_ref_screen.dart';
import 'search_screen.dart';

class _HazardCategory {
  const _HazardCategory({
    required this.title,
    required this.icon,
    required this.color,
    required this.targetTab,
  });

  final String title;
  final IconData icon;
  final Color color;
  final int targetTab;
}

class _LearningShortcut {
  const _LearningShortcut({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.targetTab,
    this.badgeText,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final int targetTab;
  final String? badgeText;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const _hazards = [
    _HazardCategory(
      title: 'Heavy Rain',
      icon: Icons.water_drop_rounded,
      color: SafetyColors.primarySlate,
      targetTab: 1,
    ),
    _HazardCategory(
      title: 'Ground Cracks',
      icon: Icons.report_problem_rounded,
      color: SafetyColors.riskCaution,
      targetTab: 1,
    ),
    _HazardCategory(
      title: 'Steep Terrain',
      icon: Icons.terrain_rounded,
      color: SafetyColors.riskHigh,
      targetTab: 1,
    ),
    _HazardCategory(
      title: 'Rockfall',
      icon: Icons.warning_amber_rounded,
      color: SafetyColors.riskCritical,
      targetTab: 1,
    ),
  ];

  static const _shortcuts = [
    _LearningShortcut(
      title: 'Inspection Checklist',
      subtitle: 'Check drainage channels, retaining walls, and slope cracks.',
      icon: Icons.checklist_rounded,
      accentColor: SafetyColors.riskSafe,
      badgeText: 'READY',
      targetTab: 2,
    ),
    _LearningShortcut(
      title: 'Slope Risk Alerts',
      subtitle: 'View current terrain advisories and warning levels.',
      icon: Icons.notifications_active_rounded,
      accentColor: SafetyColors.riskCaution,
      badgeText: 'WATCH',
      targetTab: 1,
    ),
    _LearningShortcut(
      title: 'Preparedness Guide',
      subtitle: 'Step-by-step plans before, during, and after a landslide.',
      icon: Icons.menu_book_rounded,
      accentColor: SafetyColors.primarySlate,
      targetTab: 1,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = Responsive.isTabletOrLarger(context);
    final q = _query.trim().toLowerCase();

    final filteredHazards = q.isEmpty
        ? _hazards
        : _hazards.where((h) => h.title.toLowerCase().contains(q)).toList();

    final filteredShortcuts = q.isEmpty
        ? _shortcuts
        : _shortcuts
            .where((s) =>
                s.title.toLowerCase().contains(q) ||
                s.subtitle.toLowerCase().contains(q))
            .toList();

    final tip = getDailyTip();

    return ListView(
      children: [
        ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome header
              Text(
                'Welcome to ${AppConstants.appName}',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                'Stay informed, inspect early, and stay safe on every slope.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),

              // Search bar
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                onSubmitted: (value) {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SearchScreen(initialQuery: value),
                    ),
                  );
                },
                decoration: InputDecoration(
                  hintText: 'Search hazards, checklists, or guides...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_forward_rounded),
                              tooltip: 'Search all',
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        SearchScreen(initialQuery: _query),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.clear_rounded),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                            ),
                          ],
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

              // Emergency quick-access button
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const EmergencyQuickRefScreen(),
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: SafetyColors.riskCritical,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: AppConstants.spaceMd,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.sos_rounded),
                  label: const Text(
                    'Emergency Quick Access — Call 112 & Safety Steps',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceLg),

              // Daily Safety Tip
              Text(
                'Daily Safety Tip',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: tip.title,
                subtitle: tip.explanation,
                icon: Icons.lightbulb_outline_rounded,
                accentColor: tip.color,
                badgeText: tip.tag,
              ),
              const SizedBox(height: AppConstants.spaceLg),

              // Hazard categories
              Text(
                'Hazard Categories',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              if (filteredHazards.isEmpty)
                Text(
                  'No matching hazard categories.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                Wrap(
                  spacing: AppConstants.spaceSm,
                  runSpacing: AppConstants.spaceSm,
                  children: filteredHazards.map((hazard) {
                    return ActionChip(
                      avatar: Icon(hazard.icon, color: hazard.color, size: 18),
                      label: Text(hazard.title),
                      onPressed: () => widget.onNavigate(hazard.targetTab),
                    );
                  }).toList(),
                ),
              const SizedBox(height: AppConstants.spaceLg),

              // Learning shortcuts
              Text(
                'Learning Shortcuts',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              if (filteredShortcuts.isEmpty)
                Text(
                  'No matching learning shortcuts.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else if (isWide)
                GridView(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: AppConstants.spaceSm,
                    crossAxisSpacing: AppConstants.spaceSm,
                    mainAxisExtent: 188,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: filteredShortcuts
                      .map((s) => SafetyStatusCard(
                            title: s.title,
                            subtitle: s.subtitle,
                            icon: s.icon,
                            accentColor: s.accentColor,
                            badgeText: s.badgeText,
                            onTap: () => widget.onNavigate(s.targetTab),
                          ))
                      .toList(),
                )
              else
                Column(
                  children: [
                    for (final s in filteredShortcuts) ...[
                      SafetyStatusCard(
                        title: s.title,
                        subtitle: s.subtitle,
                        icon: s.icon,
                        accentColor: s.accentColor,
                        badgeText: s.badgeText,
                        onTap: () => widget.onNavigate(s.targetTab),
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

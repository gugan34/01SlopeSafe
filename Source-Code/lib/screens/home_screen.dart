import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/responsive.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = Responsive.isTabletOrLarger(context);

    final cards = [
      SafetyStatusCard(
        title: 'Slope Risk Monitor',
        subtitle: 'Review active terrain advisories and local landslide warnings.',
        icon: Icons.warning_amber_rounded,
        accentColor: SafetyColors.riskCaution,
        badgeText: 'WATCH',
        onTap: () => onNavigate(2),
      ),
      SafetyStatusCard(
        title: 'Safety Checklist',
        subtitle: 'Inspect drainage, retaining walls, and slope cracks regularly.',
        icon: Icons.checklist_rounded,
        accentColor: SafetyColors.riskSafe,
        badgeText: 'READY',
        onTap: () => onNavigate(1),
      ),
      SafetyStatusCard(
        title: 'Evacuation Guide',
        subtitle: 'Step-by-step response plans for heavy rainfall and ground shifts.',
        icon: Icons.menu_book_rounded,
        accentColor: SafetyColors.primarySlate,
        onTap: () => onNavigate(3),
      ),
    ];

    return ListView(
      children: [
        ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.spaceLg),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [SafetyColors.primarySlate, Color(0xFF28556B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.terrain_rounded, color: Colors.white, size: 28),
                        const SizedBox(width: AppConstants.spaceSm),
                        Text(
                          AppConstants.appName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                    Text(
                      AppConstants.appTagline,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spaceLg),
              Text(
                'Quick Actions',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              if (isWide)
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: AppConstants.spaceSm,
                  crossAxisSpacing: AppConstants.spaceSm,
                  childAspectRatio: 2.6,
                  children: cards,
                )
              else
                Column(
                  children: [
                    for (final card in cards) ...[
                      card,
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

import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      children: [
        ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Preparedness Guide',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Essential actions before, during, and after a landslide.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              const SafetyStatusCard(
                title: 'Before a Slide',
                subtitle: 'Know local hazard maps, pack a go-bag, and plan two exit routes.',
                icon: Icons.shield_outlined,
                accentColor: SafetyColors.primarySlate,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'During a Slide',
                subtitle: 'Stay alert, move quickly away from the path of debris, and seek high ground.',
                icon: Icons.directions_run_rounded,
                accentColor: SafetyColors.riskHigh,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'After a Slide',
                subtitle: 'Stay away from the slide area, watch for downed lines, and report damage.',
                icon: Icons.health_and_safety_outlined,
                accentColor: SafetyColors.riskSafe,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

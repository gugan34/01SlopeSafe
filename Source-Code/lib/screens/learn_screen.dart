import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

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
                'Learn',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Landslide safety guides, warning signs, and preparedness tips.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              const SafetyStatusCard(
                title: 'Landslide Triggers',
                subtitle: 'How heavy rain, saturated soil, and steep slopes cause failure.',
                icon: Icons.terrain_rounded,
                accentColor: SafetyColors.primarySlate,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'Early Warning Signs',
                subtitle: 'Spotting ground cracks, tilting trees, and muddy runoff.',
                icon: Icons.warning_amber_rounded,
                accentColor: SafetyColors.riskCaution,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'Safe Evacuation Steps',
                subtitle: 'Move quickly away from debris paths toward higher ground.',
                icon: Icons.directions_run_rounded,
                accentColor: SafetyColors.riskHigh,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

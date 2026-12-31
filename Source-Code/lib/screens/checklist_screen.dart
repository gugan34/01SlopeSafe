import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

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
                'Inspection Checklist',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Pre-monsoon and post-rain slope safety checks.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              const SafetyStatusCard(
                title: 'Drainage Channels',
                subtitle: 'Verify ditches and culverts are clear of debris and flowing freely.',
                icon: Icons.water_drop_outlined,
                accentColor: SafetyColors.riskSafe,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'Ground & Wall Cracks',
                subtitle: 'Watch for new tension cracks on slopes, roads, or retaining walls.',
                icon: Icons.report_problem_outlined,
                accentColor: SafetyColors.riskCaution,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'Tilting Trees or Poles',
                subtitle: 'Report leaning trees, utility poles, or fences near steep terrain.',
                icon: Icons.park_outlined,
                accentColor: SafetyColors.riskHigh,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

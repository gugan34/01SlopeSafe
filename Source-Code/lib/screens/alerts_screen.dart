import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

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
                'Risk Alerts',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Current slope stability advisories and warning levels.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              const SafetyStatusCard(
                title: 'Safe — Low Risk',
                subtitle: 'No significant slope movement detected in monitored zones.',
                icon: Icons.check_circle_outline_rounded,
                accentColor: SafetyColors.riskSafe,
                badgeText: 'LOW',
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'Caution — Heavy Rain Expected',
                subtitle: 'Monitor steep embankments and avoid parking below cut slopes.',
                icon: Icons.warning_amber_rounded,
                accentColor: SafetyColors.riskCaution,
                badgeText: 'MODERATE',
              ),
              const SizedBox(height: AppConstants.spaceSm),
              const SafetyStatusCard(
                title: 'Critical — Evacuate Immediately',
                subtitle: 'Move to designated high ground if rumbling or soil slides occur.',
                icon: Icons.dangerous_outlined,
                accentColor: SafetyColors.riskCritical,
                badgeText: 'CRITICAL',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

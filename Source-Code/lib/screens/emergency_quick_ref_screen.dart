import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class EmergencyQuickRefScreen extends StatelessWidget {
  const EmergencyQuickRefScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Emergency Quick Reference',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Primary 112 banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  decoration: BoxDecoration(
                    color: SafetyColors.riskCritical,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.sos_rounded, color: Colors.white, size: 32),
                          SizedBox(width: AppConstants.spaceSm),
                          Text(
                            'EMERGENCY: CALL 112',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.spaceXs),
                      Text(
                        'Works offline • Available 24/7 for police, fire, ambulance, and rescue.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),

                Text(
                  'Emergency Helplines',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: '112 — National Emergency',
                  subtitle: 'Single emergency number for all urgent help.',
                  icon: Icons.call_rounded,
                  accentColor: SafetyColors.riskCritical,
                  badgeText: 'PRIMARY',
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: '1070 — Disaster Management',
                  subtitle: 'State disaster control room & evacuation support.',
                  icon: Icons.support_agent_rounded,
                  accentColor: SafetyColors.riskHigh,
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: '108 — Ambulance',
                  subtitle: 'Medical emergencies and injured persons.',
                  icon: Icons.local_hospital_rounded,
                  accentColor: SafetyColors.primarySlate,
                ),
                const SizedBox(height: AppConstants.spaceLg),

                Text(
                  'Key Warning Signs',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: 'Cracks, Tilting & Muddy Runoff',
                  subtitle:
                      '• New cracks in ground, roads, or walls\n'
                      '• Leaning trees, poles, or fences\n'
                      '• Sudden muddy streams or rumbling sounds',
                  icon: Icons.warning_amber_rounded,
                  accentColor: SafetyColors.riskCaution,
                  badgeText: 'WATCH',
                ),
                const SizedBox(height: AppConstants.spaceLg),

                Text(
                  'Immediate Safety Actions',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: '1. Leave Immediately',
                  subtitle: 'Do not stop to pack belongings if a slide begins.',
                  icon: Icons.directions_run_rounded,
                  accentColor: SafetyColors.riskCritical,
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: '2. Move Sideways to High Ground',
                  subtitle: 'Avoid valleys, gullies, and stream channels.',
                  icon: Icons.terrain_rounded,
                  accentColor: SafetyColors.riskHigh,
                ),
                const SizedBox(height: AppConstants.spaceSm),
                const SafetyStatusCard(
                  title: '3. Avoid Damaged Utilities',
                  subtitle: 'Stay clear of fallen wires, gas smells, and debris.',
                  icon: Icons.electrical_services_rounded,
                  accentColor: SafetyColors.primarySlate,
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceMd),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 20,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppConstants.spaceSm),
                      Expanded(
                        child: Text(
                          'Disclaimer: SlopeSafe is an educational preparedness tool and does not replace official warnings or emergency services. In a real emergency, always call 112 and follow local authority instructions.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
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

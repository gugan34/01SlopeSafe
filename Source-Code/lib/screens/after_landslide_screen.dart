import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class _AfterTopic {
  const _AfterTopic({
    required this.title,
    required this.shortSummary,
    required this.icon,
    required this.color,
    required this.steps,
  });

  final String title;
  final String shortSummary;
  final IconData icon;
  final Color color;
  final List<String> steps;
}

class AfterLandslideScreen extends StatelessWidget {
  const AfterLandslideScreen({super.key});

  static const _topics = [
    _AfterTopic(
      title: 'Stay Away from the Slide Area',
      shortSummary: 'The ground may still be unstable after the main slide.',
      icon: Icons.do_not_step_rounded,
      color: SafetyColors.riskCritical,
      steps: [
        'Do not walk, drive, or climb on fresh mud or loose rock piles.',
        'Keep children and pets away from steep edges and cracked roads.',
        'Wait for official clearance from emergency teams before returning home.',
      ],
    ),
    _AfterTopic(
      title: 'Check for Injuries',
      shortSummary: 'Help injured or trapped people without entering danger zones.',
      icon: Icons.medical_services_rounded,
      color: SafetyColors.riskSafe,
      steps: [
        'Check yourself and family members for cuts, shock, or other injuries.',
        'Direct rescue workers to anyone trapped without climbing onto unstable debris.',
        'Check on older adults, neighbors, and people with mobility needs.',
      ],
    ),
    _AfterTopic(
      title: 'Avoid Damaged Utilities',
      shortSummary: 'Watch out for downed power lines, gas leaks, and broken pipes.',
      icon: Icons.electrical_services_rounded,
      color: SafetyColors.riskHigh,
      steps: [
        'Treat every fallen power line as live and stay well back.',
        'If you smell gas or hear hissing, leave immediately and notify the utility company.',
        'Do not use tap water until officials confirm water lines are safe.',
      ],
    ),
    _AfterTopic(
      title: 'Watch for Secondary Slides',
      shortSummary: 'Additional slides and flooding often follow the first event.',
      icon: Icons.warning_amber_rounded,
      color: SafetyColors.riskCaution,
      steps: [
        'Keep listening to weather updates — more rain can trigger new slides.',
        'Stay alert for sudden muddy runoff or streams blocked by debris uphill.',
        'Move to higher ground if you notice fresh cracks or rumbling sounds.',
      ],
    ),
    _AfterTopic(
      title: 'Report to Authorities',
      shortSummary: 'Share hazards quickly so emergency crews can respond safely.',
      icon: Icons.phone_in_talk_rounded,
      color: SafetyColors.primarySlate,
      steps: [
        'Report broken gas lines, power poles, and blocked roads to local officials.',
        'Share exact location details and any trapped or injured persons.',
        'Take photos of damage only from a safe distance for insurance and recovery.',
      ],
    ),
  ];

  void _showTopicDetail(BuildContext context, _AfterTopic topic) {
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
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: topic.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(topic.icon, color: topic.color, size: 28),
                  ),
                  const SizedBox(width: AppConstants.spaceMd),
                  Expanded(
                    child: Text(
                      topic.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceMd),
              for (final step in topic.steps) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      color: topic.color,
                      size: 20,
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        step,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceSm),
              ],
              const SizedBox(height: AppConstants.spaceSm),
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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'After a Landslide',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Post-Slide Safety Guide',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Tap any topic below for clear recovery and safety actions after a landslide stops.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                for (final topic in _topics) ...[
                  SafetyStatusCard(
                    title: topic.title,
                    subtitle: topic.shortSummary,
                    icon: topic.icon,
                    accentColor: topic.color,
                    badgeText: 'RECOVERY',
                    onTap: () => _showTopicDetail(context, topic),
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

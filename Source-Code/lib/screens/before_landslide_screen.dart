import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class _PrepTopic {
  const _PrepTopic({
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

class BeforeLandslideScreen extends StatelessWidget {
  const BeforeLandslideScreen({super.key});

  static const _topics = [
    _PrepTopic(
      title: 'Family Emergency Plan',
      shortSummary: 'Agree on where to meet and who to contact.',
      icon: Icons.family_restroom_rounded,
      color: SafetyColors.primarySlate,
      steps: [
        'Choose two safe meeting spots: one near home and one outside the neighborhood.',
        'Save local emergency numbers and one out-of-area contact on every phone.',
        'Make sure children, older adults, and pets have a clear evacuation helper.',
      ],
    ),
    _PrepTopic(
      title: 'Emergency Go-Bag Kit',
      shortSummary: 'Pack essentials so you can leave within minutes.',
      icon: Icons.medical_services_outlined,
      color: SafetyColors.riskSafe,
      steps: [
        'Water (at least 3 days supply) and ready-to-eat dry food.',
        'Flashlight, extra batteries, whistle, and portable phone charger.',
        'First-aid kit, essential medicines, and copies of ID/documents in a waterproof bag.',
      ],
    ),
    _PrepTopic(
      title: 'Evacuation Routes',
      shortSummary: 'Know the safest ways to reach higher ground.',
      icon: Icons.route_rounded,
      color: SafetyColors.riskHigh,
      steps: [
        'Map at least two routes away from steep slopes, valleys, and stream channels.',
        'Practice walking your main route with your family in daylight.',
        'Never plan to wait out a landslide in a basement or near a retaining wall.',
      ],
    ),
    _PrepTopic(
      title: 'Weather & Rainfall Warnings',
      shortSummary: 'Stay ahead of storms that trigger slope failure.',
      icon: Icons.cloud_outlined,
      color: SafetyColors.riskCaution,
      steps: [
        'Turn on official weather and landslide alert notifications on your phone.',
        'Be extra cautious during heavy, continuous rain lasting more than 24 hours.',
        'If authorities issue an evacuation watch or warning, leave before nightfall if safe.',
      ],
    ),
  ];

  void _showTopicDetail(BuildContext context, _PrepTopic topic) {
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
                  child: const Text('Done'),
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
          'Before a Landslide',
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
                  'Get Ready Ahead of Time',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Simple steps you can take right now to protect your family before heavy rain or ground movement begins.',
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
                    badgeText: 'PREPARE',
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

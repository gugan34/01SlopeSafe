import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/warning_sign.dart';
import '../widgets/safety_status_card.dart';
import 'warning_sign_detail_screen.dart';

class WarningSignsScreen extends StatelessWidget {
  const WarningSignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Early Warning Signs',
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
                  'Spot Danger Early',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Landslides often give small clues before they happen. Tap any card below to learn what to watch for and how to stay safe.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                for (final topic in warningSignTopics) ...[
                  SafetyStatusCard(
                    title: topic.title,
                    subtitle: topic.shortSummary,
                    icon: topic.icon,
                    accentColor: topic.color,
                    badgeText: topic.severity,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => WarningSignDetailScreen(topic: topic),
                      ),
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

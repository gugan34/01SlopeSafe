import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/warning_sign.dart';
import '../widgets/safety_status_card.dart';

class WarningSignDetailScreen extends StatelessWidget {
  const WarningSignDetailScreen({super.key, required this.topic});

  final WarningSignTopic topic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          topic.title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  decoration: BoxDecoration(
                    color: topic.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: topic.color.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(topic.icon, size: 42, color: topic.color),
                      const SizedBox(width: AppConstants.spaceMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: AppConstants.spaceXs),
                            Text(
                              topic.whatItMeans,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Text(
                  'What to Look For',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                for (final point in topic.whatToLookFor) ...[
                  SafetyStatusCard(
                    title: point,
                    subtitle: 'Check carefully from a safe distance.',
                    icon: Icons.visibility_outlined,
                    accentColor: topic.color,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                ],
                const SizedBox(height: AppConstants.spaceMd),
                Text(
                  'What to Do Immediately',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                for (final action in topic.whatToDo) ...[
                  SafetyStatusCard(
                    title: action,
                    subtitle: 'Priority safety action',
                    icon: Icons.shield_outlined,
                    accentColor: topic.color,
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

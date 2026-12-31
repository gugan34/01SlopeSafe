import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/real_life_example.dart';
import '../widgets/safety_status_card.dart';

class RealLifeExamplesScreen extends StatelessWidget {
  const RealLifeExamplesScreen({super.key, this.filterTag});

  final String? filterTag;

  void _showExampleDetail(BuildContext context, RealLifeExample example) {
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
              Chip(
                label: Text(example.tag),
                backgroundColor: example.color.withValues(alpha: 0.12),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                example.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Text(
                'What Happened',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(example.situation, style: theme.textTheme.bodyLarge),
              const SizedBox(height: AppConstants.spaceMd),
              Text(
                'Safety Lesson',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(example.safetyLesson, style: theme.textTheme.bodyLarge),
              const SizedBox(height: AppConstants.spaceMd),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: example.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, color: example.color, size: 20),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        example.actionTaken,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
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
    final items = (filterTag == null || filterTag!.trim().isEmpty)
        ? realLifeExamples
        : realLifeExamples
            .where((e) =>
                e.tag.toLowerCase().contains(filterTag!.toLowerCase()) ||
                e.title.toLowerCase().contains(filterTag!.toLowerCase()))
            .toList();

    final displayItems = items.isEmpty ? realLifeExamples : items;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Real-Life Examples',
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
                  'Everyday Safety Scenarios',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'See how landslide awareness and quick decisions help keep people safe in daily life.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                for (final example in displayItems) ...[
                  SafetyStatusCard(
                    title: example.title,
                    subtitle: example.situation,
                    icon: example.icon,
                    accentColor: example.color,
                    badgeText: example.tag.toUpperCase(),
                    onTap: () => _showExampleDetail(context, example),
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

import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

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
                'Saved',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Bookmarked guides and offline safety references.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              const SafetyStatusCard(
                title: 'No Saved Guides Yet',
                subtitle: 'Bookmark lessons or emergency steps to access them offline.',
                icon: Icons.bookmark_border_rounded,
                accentColor: SafetyColors.accentAmber,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

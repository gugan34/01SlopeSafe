import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                'Profile',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Your safety preferences and app information.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              const SafetyStatusCard(
                title: AppConstants.appName,
                subtitle: 'Version ${AppConstants.appVersion} • ${AppConstants.appTagline}',
                icon: Icons.person_outline_rounded,
                accentColor: SafetyColors.primarySlate,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

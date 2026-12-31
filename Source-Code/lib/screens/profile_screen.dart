import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'daily_reminder_screen.dart';
import 'progress_dashboard_screen.dart';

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
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Learning Progress',
                subtitle: 'View completed topics, quiz scores, and overall progress.',
                icon: Icons.trending_up_rounded,
                accentColor: SafetyColors.riskSafe,
                badgeText: 'STATS',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProgressDashboardScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Daily Reminder',
                subtitle: 'Choose when to receive your Daily Safety Tip reminder.',
                icon: Icons.notifications_outlined,
                accentColor: SafetyColors.accentAmber,
                badgeText: 'OPT-IN',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DailyReminderScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

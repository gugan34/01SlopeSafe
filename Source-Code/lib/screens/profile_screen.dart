import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/landslide_category.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'daily_reminder_screen.dart';
import 'progress_dashboard_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'SlopeSafe Learner';
  String _location = 'Add your area';
  int _completedTopics = 0;
  int _savedCount = 0;
  int _quizAttempts = 0;
  int _bestScore = 0;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final (name, location) = await PreferencesService.getLearnerProfile();
    final topics = await PreferencesService.getCompletedTopics();
    final savedTerms = await PreferencesService.getSavedTerms();
    final savedGuides = await PreferencesService.getSavedGuides();
    final scores = await PreferencesService.getQuizScores();
    if (!mounted) return;
    setState(() {
      _name = name;
      _location = location;
      _completedTopics = topics.length;
      _savedCount = savedTerms.length + savedGuides.length;
      _quizAttempts = scores.length;
      _bestScore =
          scores.isEmpty ? 0 : scores.reduce((a, b) => a > b ? a : b);
    });
  }

  Future<void> _editProfile() async {
    final nameCtrl = TextEditingController(text: _name);
    final locationCtrl = TextEditingController(text: _location);

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: AppConstants.spaceSm),
            TextField(
              controller: locationCtrl,
              decoration: const InputDecoration(labelText: 'Location / Area'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      final newName =
          nameCtrl.text.trim().isEmpty ? 'SlopeSafe Learner' : nameCtrl.text;
      final newLocation = locationCtrl.text.trim().isEmpty
          ? 'Add your area'
          : locationCtrl.text;
      await PreferencesService.saveLearnerProfile(
        name: newName,
        location: newLocation,
      );
      await _loadProfileData();
    }

    nameCtrl.dispose();
    locationCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalTopics = landslideCategories.length;

    return RefreshIndicator(
      onRefresh: _loadProfileData,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Learner header card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spaceMd),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: SafetyColors.primarySlate
                              .withValues(alpha: 0.14),
                          child: const Icon(
                            Icons.person_rounded,
                            size: 32,
                            color: SafetyColors.primarySlate,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _name,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                _location,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Edit profile',
                          onPressed: _editProfile,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),

                Text(
                  'Learning Statistics',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Completed Topics',
                  subtitle: '$_completedTopics of $totalTopics categories explored.',
                  icon: Icons.menu_book_rounded,
                  accentColor: SafetyColors.primarySlate,
                  badgeText: '$_completedTopics/$totalTopics',
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Quiz Performance',
                  subtitle: _quizAttempts == 0
                      ? 'No quiz attempts yet.'
                      : 'Best score: $_bestScore% • $_quizAttempts attempts',
                  icon: Icons.quiz_rounded,
                  accentColor: SafetyColors.riskSafe,
                  badgeText: _quizAttempts == 0 ? 'NEW' : '$_bestScore%',
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Saved Bookmarks',
                  subtitle: '$_savedCount saved terms and guides.',
                  icon: Icons.bookmark_rounded,
                  accentColor: SafetyColors.accentAmber,
                  badgeText: '$_savedCount',
                ),
                const SizedBox(height: AppConstants.spaceLg),

                Text(
                  'Tools & Preferences',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Learning Progress',
                  subtitle: 'View completed topics, quiz scores, and overall progress.',
                  icon: Icons.trending_up_rounded,
                  accentColor: SafetyColors.riskSafe,
                  badgeText: 'STATS',
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProgressDashboardScreen(),
                      ),
                    );
                    _loadProfileData();
                  },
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
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: 'Settings',
                  subtitle: 'Theme mode, text size, and notification preferences.',
                  icon: Icons.settings_outlined,
                  accentColor: SafetyColors.primarySlate,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SettingsScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Text(
                  'SlopeSafe v${AppConstants.appVersion} is an educational preparedness app. It does not replace official emergency alerts — always call 112 in an emergency.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.4,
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

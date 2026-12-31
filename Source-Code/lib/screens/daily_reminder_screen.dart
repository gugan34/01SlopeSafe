import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/daily_tip.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class DailyReminderScreen extends StatefulWidget {
  const DailyReminderScreen({super.key});

  @override
  State<DailyReminderScreen> createState() => _DailyReminderScreenState();
}

class _DailyReminderScreenState extends State<DailyReminderScreen> {
  bool _enabled = false;
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 30);

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final enabled = await PreferencesService.isDailyReminderEnabled();
    final (hour, minute) = await PreferencesService.getDailyReminderTime();
    if (!mounted) return;
    setState(() {
      _enabled = enabled;
      _time = TimeOfDay(hour: hour, minute: minute);
    });
  }

  Future<void> _onToggleChanged(bool wantEnable) async {
    if (!wantEnable) {
      await PreferencesService.setDailyReminder(enabled: false);
      if (!mounted) return;
      setState(() => _enabled = false);
      return;
    }

    // Polite opt-in permission prompt
    final allowed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enable Daily Reminder?'),
        content: const Text(
          'SlopeSafe can send one short local reminder each day so you never miss the Daily Safety Tip. You can turn this off anytime.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Not Now'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Allow'),
          ),
        ],
      ),
    );

    if (allowed != true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Reminders remain off. You can enable them anytime here.',
          ),
        ),
      );
      return;
    }

    await PreferencesService.setDailyReminder(
      enabled: true,
      hour: _time.hour,
      minute: _time.minute,
    );
    if (!mounted) return;
    setState(() => _enabled = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Daily Safety Tip reminder scheduled for ${_time.format(context)}.',
        ),
      ),
    );
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
    );
    if (picked == null) return;
    await PreferencesService.setDailyReminder(
      enabled: _enabled,
      hour: picked.hour,
      minute: picked.minute,
    );
    if (!mounted) return;
    setState(() => _time = picked);
  }

  @override
  Widget build(BuildContext context) {
    final tip = getDailyTip();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daily Reminder',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: SwitchListTile(
                    value: _enabled,
                    onChanged: _onToggleChanged,
                    activeThumbColor: SafetyColors.riskSafe,
                    title: const Text(
                      'Daily Safety Tip Reminder',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      _enabled
                          ? 'Active • ${_time.format(context)} daily'
                          : 'Off • Opt in anytime',
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.schedule_rounded),
                    title: const Text('Reminder Time'),
                    subtitle: Text(_time.format(context)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: _pickTime,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Text(
                  'Today\'s Tip Preview',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                SafetyStatusCard(
                  title: tip.title,
                  subtitle: tip.explanation,
                  icon: Icons.lightbulb_outline_rounded,
                  accentColor: tip.color,
                  badgeText: tip.tag,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

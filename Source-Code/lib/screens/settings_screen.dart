import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_settings.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _reminderEnabled = false;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 8, minute: 30);

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    final enabled = await PreferencesService.isDailyReminderEnabled();
    final (h, m) = await PreferencesService.getDailyReminderTime();
    if (!mounted) return;
    setState(() {
      _reminderEnabled = enabled;
      _reminderTime = TimeOfDay(hour: h, minute: m);
    });
  }

  Future<void> _toggleReminder(bool enabled) async {
    await PreferencesService.setDailyReminder(
      enabled: enabled,
      hour: _reminderTime.hour,
      minute: _reminderTime.minute,
    );
    if (!mounted) return;
    setState(() => _reminderEnabled = enabled);
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );
    if (picked == null) return;
    await PreferencesService.setDailyReminder(
      enabled: _reminderEnabled,
      hour: picked.hour,
      minute: picked.minute,
    );
    if (!mounted) return;
    setState(() => _reminderTime = picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = AppSettings.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListenableBuilder(
        listenable: settings,
        builder: (context, _) {
          return ListView(
            children: [
              ResponsiveContent(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Appearance',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.spaceMd),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Theme Mode',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: AppConstants.spaceSm),
                            SegmentedButton<ThemeMode>(
                              segments: const [
                                ButtonSegment(
                                  value: ThemeMode.light,
                                  label: Text('Light'),
                                  icon: Icon(Icons.light_mode_outlined),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.dark,
                                  label: Text('Dark'),
                                  icon: Icon(Icons.dark_mode_outlined),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.system,
                                  label: Text('System'),
                                  icon: Icon(Icons.settings_brightness_outlined),
                                ),
                              ],
                              selected: {settings.themeMode},
                              onSelectionChanged: (values) {
                                settings.setThemeMode(values.first);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.spaceMd),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Text Size',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: AppConstants.spaceSm),
                            SegmentedButton<double>(
                              segments: const [
                                ButtonSegment(value: 0.9, label: Text('Small')),
                                ButtonSegment(value: 1.0, label: Text('Normal')),
                                ButtonSegment(value: 1.15, label: Text('Large')),
                              ],
                              selected: {settings.textScale},
                              onSelectionChanged: (values) {
                                settings.setTextScale(values.first);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    Text(
                      'Notifications',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                    Card(
                      child: SwitchListTile(
                        value: _reminderEnabled,
                        onChanged: _toggleReminder,
                        activeThumbColor: SafetyColors.riskSafe,
                        title: const Text(
                          'Daily Safety Tip Reminder',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          _reminderEnabled
                              ? 'Enabled • ${_reminderTime.format(context)}'
                              : 'Disabled',
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.schedule_rounded),
                        title: const Text('Reminder Time'),
                        subtitle: Text(_reminderTime.format(context)),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: _pickReminderTime,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class _ResponseStep {
  const _ResponseStep({
    required this.stepNumber,
    required this.title,
    required this.summary,
    required this.details,
    required this.icon,
    required this.color,
  });

  final int stepNumber;
  final String title;
  final String summary;
  final String details;
  final IconData icon;
  final Color color;
}

class DuringLandslideScreen extends StatefulWidget {
  const DuringLandslideScreen({super.key});

  @override
  State<DuringLandslideScreen> createState() => _DuringLandslideScreenState();
}

class _DuringLandslideScreenState extends State<DuringLandslideScreen> {
  int _currentStep = 0;

  static const _steps = [
    _ResponseStep(
      stepNumber: 1,
      title: 'Move Away from the Slope',
      summary: 'Leave the danger zone immediately — do not pause for belongings.',
      details:
          'If you hear rumbling or see soil and rocks moving, move quickly sideways out of the slide path toward higher, stable ground. Never try to outrun a landslide straight downhill.',
      icon: Icons.directions_run_rounded,
      color: SafetyColors.riskCritical,
    ),
    _ResponseStep(
      stepNumber: 2,
      title: 'Avoid Valleys & Stream Channels',
      summary: 'Debris flows rush fastest along gullies, rivers, and low roads.',
      details:
          'Steep valleys, ditches, and stream beds funnel mud, rocks, and trees at high speed. Stay well above water channels and do not cross bridges or flooded roads during a storm.',
      icon: Icons.waves_rounded,
      color: SafetyColors.riskHigh,
    ),
    _ResponseStep(
      stepNumber: 3,
      title: 'Protect Your Head & Body',
      summary: 'If escape is impossible, curl up tightly and shield your head.',
      details:
          'If debris reaches you before you can get clear, curl into a tight ball and cover your head and neck with your arms, backpack, or nearby sturdy cover to reduce injury from falling rocks.',
      icon: Icons.health_and_safety_rounded,
      color: SafetyColors.riskCaution,
    ),
    _ResponseStep(
      stepNumber: 4,
      title: 'Follow Official Instructions',
      summary: 'Stay in a safe area and listen to emergency authorities.',
      details:
          'Once you reach stable high ground, stay tuned to radio or official alerts. Do not return home or enter damaged roads until emergency teams declare the area safe.',
      icon: Icons.campaign_rounded,
      color: SafetyColors.primarySlate,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final step = _steps[_currentStep];
    final isFirst = _currentStep == 0;
    final isLast = _currentStep == _steps.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'During a Landslide',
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
                  'Step ${step.stepNumber} of ${_steps.length}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: step.color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                LinearProgressIndicator(
                  value: (step.stepNumber) / _steps.length,
                  color: step.color,
                  backgroundColor: step.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  minHeight: 8,
                ),
                const SizedBox(height: AppConstants.spaceLg),
                // Active step card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  decoration: BoxDecoration(
                    color: step.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: step.color.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(step.icon, size: 48, color: step.color),
                      const SizedBox(height: AppConstants.spaceMd),
                      Text(
                        step.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceXs),
                      Text(
                        step.summary,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: step.color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceMd),
                      Text(
                        step.details,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: isFirst
                            ? null
                            : () => setState(() => _currentStep--),
                        icon: const Icon(Icons.arrow_back_rounded),
                        label: const Text('Previous'),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          if (isLast) {
                            Navigator.of(context).pop();
                          } else {
                            setState(() => _currentStep++);
                          }
                        },
                        icon: Icon(
                          isLast
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(isLast ? 'Finish' : 'Next Step'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Text(
                  'Jump to Any Step',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                for (var i = 0; i < _steps.length; i++) ...[
                  SafetyStatusCard(
                    title: '${_steps[i].stepNumber}. ${_steps[i].title}',
                    subtitle: _steps[i].summary,
                    icon: _steps[i].icon,
                    accentColor: _steps[i].color,
                    badgeText: i == _currentStep ? 'ACTIVE' : null,
                    onTap: () => setState(() => _currentStep = i),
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

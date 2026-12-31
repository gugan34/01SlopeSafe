import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.homeBuilder});

  final WidgetBuilder homeBuilder;

  Future<void> _finishOnboarding(BuildContext context) async {
    await PreferencesService.setOnboardingCompleted();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: homeBuilder),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spaceLg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.shield_rounded,
                    size: 72,
                    color: SafetyColors.primarySlate,
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  Text(
                    'Welcome to ${AppConstants.appName}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  Text(
                    'Monitor slope risks, complete safety inspections, and stay prepared for landslide emergencies.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceXl),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => _finishOnboarding(context),
                      child: const Text('Get Started'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

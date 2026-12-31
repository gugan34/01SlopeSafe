import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'checklist_screen.dart';
import 'flashcards_screen.dart';
import 'quiz_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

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
                'Practice',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Test your readiness with quick inspections and safety drills.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              SafetyStatusCard(
                title: 'Slope Inspection Checklist',
                subtitle: 'Practice checking drainage, retaining walls, and terrain.',
                icon: Icons.checklist_rounded,
                accentColor: SafetyColors.riskSafe,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ChecklistScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Emergency Response Quiz',
                subtitle: 'Check how fast you can identify high-risk warning signs.',
                icon: Icons.quiz_outlined,
                accentColor: SafetyColors.primarySlate,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const QuizScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Safety Flashcards',
                subtitle: 'Flip through key landslide terms and safety questions.',
                icon: Icons.style_outlined,
                accentColor: SafetyColors.accentAmber,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FlashcardsScreen(),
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

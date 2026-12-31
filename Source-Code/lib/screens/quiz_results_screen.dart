import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class QuizResultItem {
  const QuizResultItem({
    required this.question,
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.explanation,
    required this.isCorrect,
  });

  final String question;
  final String selectedAnswer;
  final String correctAnswer;
  final String explanation;
  final bool isCorrect;
}

class QuizResultsScreen extends StatelessWidget {
  const QuizResultsScreen({
    super.key,
    required this.score,
    required this.results,
    required this.onRetry,
  });

  final int score;
  final List<QuizResultItem> results;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = results.length;
    final percent = total == 0 ? 0 : ((score / total) * 100).round();
    final passed = percent >= 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz Results',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Score summary card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  decoration: BoxDecoration(
                    color: (passed
                            ? SafetyColors.riskSafe
                            : SafetyColors.riskCaution)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: (passed
                              ? SafetyColors.riskSafe
                              : SafetyColors.riskCaution)
                          .withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        passed
                            ? Icons.emoji_events_rounded
                            : Icons.school_rounded,
                        size: 56,
                        color: passed
                            ? SafetyColors.riskSafe
                            : SafetyColors.riskCaution,
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      Text(
                        passed ? 'Well Done!' : 'Keep Practicing!',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceXs),
                      Text(
                        'Score: $score / $total ($percent%)',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),

                Text(
                  'Answer Review',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                for (var i = 0; i < results.length; i++) ...[
                  _buildReviewCard(theme, i + 1, results[i]),
                  const SizedBox(height: AppConstants.spaceSm),
                ],
                const SizedBox(height: AppConstants.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(context).pop();
                          onRetry();
                        },
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Retry'),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () =>
                            Navigator.of(context).popUntil((r) => r.isFirst),
                        icon: const Icon(Icons.arrow_back_rounded),
                        label: const Text('Back to Practice'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(ThemeData theme, int number, QuizResultItem item) {
    final accent =
        item.isCorrect ? SafetyColors.riskSafe : SafetyColors.riskCritical;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  item.isCorrect
                      ? Icons.check_circle_rounded
                      : Icons.cancel_rounded,
                  color: accent,
                ),
                const SizedBox(width: AppConstants.spaceSm),
                Expanded(
                  child: Text(
                    '$number. ${item.question}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Text(
              'Your answer: ${item.selectedAnswer}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: accent,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (!item.isCorrect) ...[
              const SizedBox(height: 2),
              Text(
                'Correct answer: ${item.correctAnswer}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: SafetyColors.riskSafe,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: AppConstants.spaceXs),
            Text(
              item.explanation,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

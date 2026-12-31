import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/landslide_category.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class ProgressDashboardScreen extends StatefulWidget {
  const ProgressDashboardScreen({super.key});

  @override
  State<ProgressDashboardScreen> createState() =>
      _ProgressDashboardScreenState();
}

class _ProgressDashboardScreenState extends State<ProgressDashboardScreen> {
  Set<String> _completedTopics = {};
  List<int> _quizScores = [];

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final topics = await PreferencesService.getCompletedTopics();
    final scores = await PreferencesService.getQuizScores();
    if (!mounted) return;
    setState(() {
      _completedTopics = topics;
      _quizScores = scores;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalTopics = landslideCategories.length;
    final doneTopics = _completedTopics.length;
    final topicProgress = totalTopics == 0 ? 0.0 : doneTopics / totalTopics;
    final quizDone = _quizScores.isNotEmpty;
    final bestScore = _quizScores.isEmpty
        ? 0
        : _quizScores.reduce((a, b) => a > b ? a : b);

    // Overall progress: 80% topics + 20% completing at least one quiz
    final overallProgress =
        (topicProgress * 0.8 + (quizDone ? 0.2 : 0.0)).clamp(0.0, 1.0);
    final overallPercent = (overallProgress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learning Progress',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh progress',
            onPressed: _loadProgress,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadProgress,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ResponsiveContent(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spaceLg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Overall Progress',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '$overallPercent%',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: SafetyColors.riskSafe,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.spaceSm),
                          LinearProgressIndicator(
                            value: overallProgress,
                            minHeight: 12,
                            color: SafetyColors.riskSafe,
                            backgroundColor:
                                SafetyColors.riskSafe.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          const SizedBox(height: AppConstants.spaceXs),
                          Text(
                            'Progress updates automatically as you read guides and finish quizzes.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceMd),
                  SafetyStatusCard(
                    title: 'Completed Topics',
                    subtitle: '$doneTopics of $totalTopics landslide categories viewed.',
                    icon: Icons.menu_book_rounded,
                    accentColor: SafetyColors.primarySlate,
                    badgeText: '$doneTopics/$totalTopics',
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  SafetyStatusCard(
                    title: 'Quiz Scores',
                    subtitle: quizDone
                        ? 'Best score: $bestScore% • Attempts: ${_quizScores.length}'
                        : 'No quizzes completed yet. Try the Practice tab!',
                    icon: Icons.quiz_rounded,
                    accentColor: SafetyColors.accentAmber,
                    badgeText: quizDone ? '$bestScore%' : 'NEW',
                  ),
                  if (_quizScores.isNotEmpty) ...[
                    const SizedBox(height: AppConstants.spaceLg),
                    Text(
                      'Recent Quiz Scores',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceSm),
                    Wrap(
                      spacing: AppConstants.spaceSm,
                      runSpacing: AppConstants.spaceSm,
                      children: [
                        for (var i = 0; i < _quizScores.length; i++)
                          Chip(
                            label: Text('Attempt ${i + 1}: ${_quizScores[i]}%'),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

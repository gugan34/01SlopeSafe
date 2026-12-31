import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import '../services/preferences_service.dart';
import 'quiz_results_screen.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = [
    _QuizQuestion(
      category: 'Landslide Basics',
      question: 'Which weather condition most commonly triggers landslides?',
      options: [
        'Light afternoon breeze',
        'Heavy or prolonged rainfall',
        'Cold dry air',
        'Clear sunny skies',
      ],
      correctIndex: 1,
      explanation:
          'Intense or continuous rain saturates soil, making slopes heavier and weaker.',
    ),
    _QuizQuestion(
      category: 'Warning Signs',
      question: 'Which of these is an early warning sign of a landslide?',
      options: [
        'Fresh curved cracks in the ground or walls',
        'Birds singing in the morning',
        'Dry dust on a flat road',
        'Calm clear stream water',
      ],
      correctIndex: 0,
      explanation:
          'New cracks in soil, roads, or foundations indicate that the ground may be shifting.',
    ),
    _QuizQuestion(
      category: 'Preparedness',
      question: 'What should you keep ready in an emergency go-bag?',
      options: [
        'Heavy furniture',
        'Water, dry food, flashlight, first-aid kit, and ID copies',
        'Only extra shoes',
        'Glass decorations',
      ],
      correctIndex: 1,
      explanation:
          'A compact go-bag lets you evacuate quickly with essentials for at least 3 days.',
    ),
    _QuizQuestion(
      category: 'Safe Response',
      question: 'If a landslide starts nearby, which direction should you move?',
      options: [
        'Straight downhill inside a valley',
        'Toward a stream bed for cover',
        'Sideways away from the debris path toward high ground',
        'Back inside to pack belongings',
      ],
      correctIndex: 2,
      explanation:
          'Move quickly sideways out of the slide path toward higher, stable ground.',
    ),
    _QuizQuestion(
      category: 'Emergency',
      question: 'Which national emergency number should you call for urgent help?',
      options: ['112', '555', '900', '123'],
      correctIndex: 0,
      explanation:
          '112 is the 24/7 national emergency number for police, fire, ambulance, and rescue.',
    ),
  ];

  int _currentIndex = 0;
  int? _selectedOption;
  bool _submitted = false;
  int _score = 0;
  final List<QuizResultItem> _resultItems = [];

  void _submitAnswer() {
    if (_selectedOption == null || _submitted) return;
    final q = _questions[_currentIndex];
    final isCorrect = _selectedOption == q.correctIndex;
    setState(() {
      _submitted = true;
      if (isCorrect) _score++;
      _resultItems.add(
        QuizResultItem(
          question: q.question,
          selectedAnswer: q.options[_selectedOption!],
          correctAnswer: q.options[q.correctIndex],
          explanation: q.explanation,
          isCorrect: isCorrect,
        ),
      );
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _submitted = false;
      });
    } else {
      final percent = ((_score / _questions.length) * 100).round();
      PreferencesService.recordQuizScore(percent);
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => QuizResultsScreen(
            score: _score,
            results: List<QuizResultItem>.from(_resultItems),
            onRetry: _restartQuiz,
          ),
        ),
      );
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _submitted = false;
      _score = 0;
      _resultItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Practice Quiz',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: _buildQuestion(theme),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestion(ThemeData theme) {
    final q = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Chip(label: Text(q.category)),
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceXs),
        LinearProgressIndicator(
          value: progress,
          minHeight: 8,
          borderRadius: BorderRadius.circular(8),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        Text(
          q.question,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        for (var i = 0; i < q.options.length; i++) ...[
          _buildOptionCard(theme, q, i),
          const SizedBox(height: AppConstants.spaceSm),
        ],
        if (_submitted) ...[
          const SizedBox(height: AppConstants.spaceSm),
          SafetyStatusCard(
            title: _selectedOption == q.correctIndex
                ? 'Correct!'
                : 'Not quite right',
            subtitle: q.explanation,
            icon: _selectedOption == q.correctIndex
                ? Icons.check_circle_rounded
                : Icons.info_outline_rounded,
            accentColor: _selectedOption == q.correctIndex
                ? SafetyColors.riskSafe
                : SafetyColors.riskCritical,
          ),
        ],
        const SizedBox(height: AppConstants.spaceLg),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _selectedOption == null
                ? null
                : (_submitted ? _nextQuestion : _submitAnswer),
            child: Text(
              _submitted
                  ? (_currentIndex == _questions.length - 1
                      ? 'See Score'
                      : 'Next Question')
                  : 'Submit Answer',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOptionCard(ThemeData theme, _QuizQuestion q, int index) {
    final isSelected = _selectedOption == index;
    final isCorrect = index == q.correctIndex;

    Color? borderColor;
    if (_submitted && isCorrect) {
      borderColor = SafetyColors.riskSafe;
    } else if (_submitted && isSelected && !isCorrect) {
      borderColor = SafetyColors.riskCritical;
    } else if (isSelected) {
      borderColor = theme.colorScheme.primary;
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: borderColor ?? Colors.grey.shade300,
          width: borderColor != null ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: _submitted
            ? null
            : () => setState(() => _selectedOption = index),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: borderColor ?? theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppConstants.spaceSm),
              Expanded(
                child: Text(
                  q.options[index],
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummary(ThemeData theme) {
    final total = _questions.length;
    final percent = ((_score / total) * 100).round();
    final passed = percent >= 60;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: AppConstants.spaceLg),
        Icon(
          passed ? Icons.emoji_events_rounded : Icons.refresh_rounded,
          size: 72,
          color: passed ? SafetyColors.riskSafe : SafetyColors.riskCaution,
        ),
        const SizedBox(height: AppConstants.spaceMd),
        Text(
          passed ? 'Great Job!' : 'Keep Practicing!',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        Text(
          'You scored $_score out of $total ($percent%)',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppConstants.spaceXl),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _restartQuiz,
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Retake Quiz'),
          ),
        ),
      ],
    );
  }
}

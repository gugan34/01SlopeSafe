import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';

class _FlashcardData {
  const _FlashcardData({
    required this.label,
    required this.front,
    required this.back,
    required this.color,
  });

  final String label;
  final String front;
  final String back;
  final Color color;
}

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  static const _cards = [
    _FlashcardData(
      label: 'TERM',
      front: 'Debris Flow',
      back:
          'A fast-moving mix of water, mud, rocks, and branches rushing down steep channels or canyons.',
      color: SafetyColors.riskCritical,
    ),
    _FlashcardData(
      label: 'WARNING SIGN',
      front: 'What does a fresh curved crack on a hillside road mean?',
      back:
          'It is a tension crack showing that soil may be pulling apart and starting to move downhill.',
      color: SafetyColors.riskCaution,
    ),
    _FlashcardData(
      label: 'TERM',
      front: 'Soil Saturation',
      back:
          'When heavy or prolonged rain fills all gaps in the soil, increasing weight and reducing slope strength.',
      color: SafetyColors.primarySlate,
    ),
    _FlashcardData(
      label: 'SAFETY QUESTION',
      front: 'Which direction should you move if a landslide starts nearby?',
      back:
          'Move quickly sideways out of the debris path toward higher, stable ground.',
      color: SafetyColors.riskHigh,
    ),
    _FlashcardData(
      label: 'EMERGENCY',
      front: 'Which single number reaches emergency rescue 24/7?',
      back: '112 — the national emergency number for police, fire, ambulance, and rescue.',
      color: SafetyColors.riskSafe,
    ),
  ];

  int _index = 0;
  bool _showBack = false;

  void _flipCard() {
    setState(() => _showBack = !_showBack);
  }

  void _nextCard() {
    if (_index < _cards.length - 1) {
      setState(() {
        _index++;
        _showBack = false;
      });
    }
  }

  void _previousCard() {
    if (_index > 0) {
      setState(() {
        _index--;
        _showBack = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = _cards[_index];
    final isFirst = _index == 0;
    final isLast = _index == _cards.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flashcards',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(
                      label: Text(_showBack ? 'ANSWER' : card.label),
                      backgroundColor: card.color.withValues(alpha: 0.14),
                    ),
                    Text(
                      'Card ${_index + 1} of ${_cards.length}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceMd),
                GestureDetector(
                  onTap: _flipCard,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    child: Container(
                      key: ValueKey('$_index-$_showBack'),
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 240),
                      padding: const EdgeInsets.all(AppConstants.spaceXl),
                      decoration: BoxDecoration(
                        color: _showBack
                            ? card.color.withValues(alpha: 0.12)
                            : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: card.color.withValues(alpha: _showBack ? 0.5 : 0.25),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _showBack ? card.back : card.front,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spaceLg),
                          Text(
                            _showBack
                                ? 'Tap to see question'
                                : 'Tap to reveal answer',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: card.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                FilledButton.icon(
                  onPressed: _flipCard,
                  icon: const Icon(Icons.flip_rounded),
                  label: Text(_showBack ? 'Show Front' : 'Flip Card'),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: isFirst ? null : _previousCard,
                        icon: const Icon(Icons.arrow_back_rounded),
                        label: const Text('Previous'),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: isLast ? null : _nextCard,
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: const Text('Next'),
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
}

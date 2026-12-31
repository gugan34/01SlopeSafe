import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class DailyTip {
  const DailyTip({
    required this.title,
    required this.explanation,
    required this.tag,
    required this.color,
  });

  final String title;
  final String explanation;
  final String tag;
  final Color color;
}

const List<DailyTip> dailySafetyTips = [
  DailyTip(
    title: 'Check Drainage Before Heavy Rain',
    explanation:
        'Clearing leaves from gutters and ditches helps rainwater flow safely away from steep slopes.',
    tag: 'PREPAREDNESS',
    color: SafetyColors.riskSafe,
  ),
  DailyTip(
    title: 'Know the Sound of a Debris Flow',
    explanation:
        'A low rumbling sound that grows louder after rain is a sign to move immediately to higher ground.',
    tag: 'WARNING SIGN',
    color: SafetyColors.riskCritical,
  ),
  DailyTip(
    title: 'Watch for New Ground Cracks',
    explanation:
        'Fresh curved cracks on hillside roads or yards often mean the soil is beginning to pull downhill.',
    tag: 'WARNING SIGN',
    color: SafetyColors.riskCaution,
  ),
  DailyTip(
    title: 'Move Sideways, Not Downhill',
    explanation:
        'If a landslide starts, move sideways out of the debris path toward higher, stable ground.',
    tag: 'SAFE RESPONSE',
    color: SafetyColors.riskHigh,
  ),
  DailyTip(
    title: 'Save 112 in Every Family Phone',
    explanation:
        '112 connects you 24/7 to police, fire, ambulance, and rescue teams even without full mobile signal.',
    tag: 'EMERGENCY',
    color: SafetyColors.primarySlate,
  ),
];

/// Deterministically selects one tip per calendar day so it refreshes daily.
DailyTip getDailyTip([DateTime? date]) {
  final now = date ?? DateTime.now();
  final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
  return dailySafetyTips[dayOfYear % dailySafetyTips.length];
}

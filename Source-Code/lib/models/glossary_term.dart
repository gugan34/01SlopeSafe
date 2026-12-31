import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GlossaryTerm {
  const GlossaryTerm({
    required this.term,
    required this.category,
    required this.shortMeaning,
    required this.detailedExplanation,
    required this.realLifeExample,
    required this.safetyTip,
    required this.color,
  });

  final String term;
  final String category;
  final String shortMeaning;
  final String detailedExplanation;
  final String realLifeExample;
  final String safetyTip;
  final Color color;
}

const List<GlossaryTerm> glossaryTerms = [
  GlossaryTerm(
    term: 'Debris Flow',
    category: 'Geological',
    shortMeaning: 'Fast-moving mix of water, mud, rocks, and branches.',
    detailedExplanation:
        'A debris flow is a rapid, water-saturated flow of soil, boulders, and vegetation rushing down steep channels or canyons. It can travel far beyond the steep slope where it started.',
    realLifeExample:
        'After intense monsoon rain in hilly regions, streams can suddenly turn into thick muddy surges carrying boulders down road gullies.',
    safetyTip:
        'Move sideways out of drainage channels toward high ground immediately if you hear rumbling.',
    color: SafetyColors.riskCritical,
  ),
  GlossaryTerm(
    term: 'Tension Crack',
    category: 'Warning Sign',
    shortMeaning: 'An open crack near the top of a slope showing soil pulling apart.',
    detailedExplanation:
        'Tension cracks form when gravity begins pulling a mass of earth downhill. They often appear on hillsides, roads, or driveways before a major landslide occurs.',
    realLifeExample:
        'A curved crack appearing across a hillside road shoulder after two days of steady rain often signals the upper edge of a moving slope.',
    safetyTip:
        'Report widening cracks to local authorities and stay away from the slope edge.',
    color: SafetyColors.riskCaution,
  ),
  GlossaryTerm(
    term: 'Soil Saturation',
    category: 'Trigger',
    shortMeaning: 'When ground absorbs so much water it loses strength.',
    detailedExplanation:
        'During prolonged or intense rainfall, water fills the gaps between soil particles. This increases the slope weight and reduces friction, making a slide much more likely.',
    realLifeExample:
        'Even a moderate hillside garden can slip during a week-long storm when the soil becomes as heavy and soft as wet clay.',
    safetyTip:
        'Be extra alert during heavy multi-day storms and avoid steep embankments.',
    color: SafetyColors.primarySlate,
  ),
  GlossaryTerm(
    term: 'Rockfall',
    category: 'Geological',
    shortMeaning: 'Sudden detachment and drop of rocks from a cliff or steep cut.',
    detailedExplanation:
        'Rockfalls occur when fractured rocks break loose from steep cliffs or road cuts due to weathering, freeze-thaw cycles, rain, or earthquakes.',
    realLifeExample:
        'Mountain highways frequently have wire mesh nets and warning signs where loose boulders bounce onto the roadway after heavy rain.',
    safetyTip:
        'Watch for falling-rock warning signs and avoid stopping below steep rock faces.',
    color: SafetyColors.riskHigh,
  ),
  GlossaryTerm(
    term: 'Retaining Wall',
    category: 'Preparedness',
    shortMeaning: 'A strong structure built to hold back soil on a slope.',
    detailedExplanation:
        'Retaining walls stabilize steep terrain around homes and roads. Proper weep holes and drainage behind the wall prevent dangerous water pressure buildup.',
    realLifeExample:
        'Terraced neighborhoods use concrete or stone retaining walls with small drain pipes to keep backyard soil from sliding after storms.',
    safetyTip:
        'Inspect retaining walls after heavy rain for bulging, tilting, or clogged drains.',
    color: SafetyColors.riskSafe,
  ),
  GlossaryTerm(
    term: 'Evacuation Zone',
    category: 'Emergency',
    shortMeaning: 'An area officials declare unsafe during active slope hazards.',
    detailedExplanation:
        'Emergency agencies designate evacuation zones based on hazard maps, rainfall thresholds, and active ground movement reports to keep residents out of debris paths.',
    realLifeExample:
        'When rainfall exceeds local alert thresholds, district authorities temporarily close homes at the base of steep valleys until slopes are inspected.',
    safetyTip:
        'Follow evacuation orders immediately and wait for official clearance before returning.',
    color: SafetyColors.riskCritical,
  ),
];

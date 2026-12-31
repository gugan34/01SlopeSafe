import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class RiskFactor {
  const RiskFactor({
    required this.title,
    required this.type,
    required this.shortSummary,
    required this.explanation,
    required this.howToReduceRisk,
    required this.icon,
    required this.color,
  });

  final String title;
  final String type;
  final String shortSummary;
  final String explanation;
  final String howToReduceRisk;
  final IconData icon;
  final Color color;
}

const List<RiskFactor> riskFactors = [
  RiskFactor(
    title: 'Heavy Rainfall',
    type: 'NATURAL TRIGGER',
    shortSummary: 'Intense rain soaks soil and makes slopes heavy and weak.',
    explanation:
        'When rain falls faster than the ground can drain, water fills the spaces between soil particles. This adds weight and reduces friction, causing the slope to slip downhill.',
    howToReduceRisk:
        'Keep drainage ditches, gutters, and culverts clear before storm season and monitor local rainfall alerts.',
    icon: Icons.water_drop_rounded,
    color: SafetyColors.primarySlate,
  ),
  RiskFactor(
    title: 'Earthquakes',
    type: 'NATURAL TRIGGER',
    shortSummary: 'Ground shaking breaks loose fractured rock and weak soil.',
    explanation:
        'Sudden seismic waves can crack steep hillsides, weaken underground rock layers, and trigger both immediate landslides and delayed slides days later.',
    howToReduceRisk:
        'Stay away from steep cliffs and embankments during and after earthquakes, especially if rain follows.',
    icon: Icons.vibration_rounded,
    color: SafetyColors.riskCritical,
  ),
  RiskFactor(
    title: 'Deforestation',
    type: 'HUMAN FACTOR',
    shortSummary: 'Removing trees strips away roots that hold soil together.',
    explanation:
        'Tree roots act like a natural net anchoring soil onto hillsides. Clearing forests for farming or development leaves slopes exposed to erosion and rapid saturation.',
    howToReduceRisk:
        'Protect existing hillside vegetation and plant deep-rooted native grasses, shrubs, and trees.',
    icon: Icons.forest_outlined,
    color: SafetyColors.riskCaution,
  ),
  RiskFactor(
    title: 'Unsafe Construction',
    type: 'HUMAN FACTOR',
    shortSummary: 'Cutting steep slopes or adding heavy weight weakens terrain.',
    explanation:
        'Excavating the base of a hill removes natural support, while building heavy structures without proper retaining walls or drainage pushes the slope past its limit.',
    howToReduceRisk:
        'Follow local building codes, get geotechnical checks before hillside building, and engineer proper retaining walls.',
    icon: Icons.construction_rounded,
    color: SafetyColors.riskHigh,
  ),
  RiskFactor(
    title: 'Poor Drainage',
    type: 'RISK CONDITION',
    shortSummary: 'Blocked drains and leaking pipes push water into slopes.',
    explanation:
        'Water from clogged stormwater drains, broken septic systems, or leaking water pipes quietly saturates the ground behind walls and beneath roads.',
    howToReduceRisk:
        'Inspect outdoor pipes regularly and direct roof runoff away from steep slopes.',
    icon: Icons.plumbing_rounded,
    color: SafetyColors.riskCaution,
  ),
];

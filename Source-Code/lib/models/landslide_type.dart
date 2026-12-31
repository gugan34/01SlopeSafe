import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class LandslideType {
  const LandslideType({
    required this.name,
    required this.speed,
    required this.shortSummary,
    required this.howItHappens,
    required this.safetyAdvice,
    required this.icon,
    required this.color,
  });

  final String name;
  final String speed;
  final String shortSummary;
  final String howItHappens;
  final String safetyAdvice;
  final IconData icon;
  final Color color;
}

const List<LandslideType> landslideTypes = [
  LandslideType(
    name: 'Falls',
    speed: 'VERY FAST',
    shortSummary: 'Rocks or soil suddenly break free and drop through the air.',
    howItHappens:
        'Falls happen on very steep slopes or cliffs when fractured rock loosens from weathering, heavy rain, or earthquakes and bounces downward.',
    safetyAdvice:
        'Avoid stopping or parking below steep rock faces and watch for falling-rock warning signs.',
    icon: Icons.south_rounded,
    color: SafetyColors.riskCritical,
  ),
  LandslideType(
    name: 'Topples',
    speed: 'MODERATE',
    shortSummary: 'A block of rock or soil tilts forward and rotates outward.',
    howItHappens:
        'Water pressure or gravity forces vertical slabs of rock or soil to pivot around a point near their base until they tip over.',
    safetyAdvice:
        'Stay clear of overhanging ledges and report leaning rock columns or retaining walls.',
    icon: Icons.rotate_right_rounded,
    color: SafetyColors.riskHigh,
  ),
  LandslideType(
    name: 'Slides',
    speed: 'SLOW TO FAST',
    shortSummary: 'A coherent mass of earth moves downhill along a weak layer.',
    howItHappens:
        'Slides occur when heavy rain weakens a layer of clay or rock beneath the surface, allowing the entire upper slope to slip downward together.',
    safetyAdvice:
        'Watch for curved cracks at the top of a hillside and bulging soil at the bottom.',
    icon: Icons.trending_down_rounded,
    color: SafetyColors.riskCaution,
  ),
  LandslideType(
    name: 'Spreads',
    speed: 'MODERATE',
    shortSummary: 'Flat or gentle ground cracks apart and moves sideways.',
    howItHappens:
        'Usually triggered by earthquakes, soft saturated soil underneath turns temporarily liquid, causing the firmer ground above to split and spread.',
    safetyAdvice:
        'Move away from cracked, sinking flat ground near rivers or coastal slopes after shaking.',
    icon: Icons.unfold_more_rounded,
    color: SafetyColors.primarySlate,
  ),
  LandslideType(
    name: 'Flows',
    speed: 'VERY FAST',
    shortSummary: 'Water-soaked mud, rocks, and debris rush downhill like a fluid.',
    howItHappens:
        'Intense rain saturates loose soil on steep slopes until it behaves like thick concrete, racing down gullies and valleys.',
    safetyAdvice:
        'Never stay in canyons or drainage channels during heavy storms. Move sideways to high ground.',
    icon: Icons.waves_rounded,
    color: SafetyColors.riskCritical,
  ),
];

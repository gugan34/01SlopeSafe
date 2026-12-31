import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class CategoryTopic {
  const CategoryTopic({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class LandslideCategory {
  const LandslideCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.topics,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<CategoryTopic> topics;
}

const List<LandslideCategory> landslideCategories = [
  LandslideCategory(
    id: 'basics',
    title: 'Landslide Basics',
    subtitle: 'What landslides are and how slopes fail.',
    icon: Icons.terrain_rounded,
    accentColor: SafetyColors.primarySlate,
    topics: [
      CategoryTopic(
        title: 'Definition',
        detail:
            'A landslide is the downward movement of rock, earth, or debris down a slope due to gravity.',
      ),
      CategoryTopic(
        title: 'Common Types',
        detail:
            'Falls, topples, slides, spreads, and debris flows are the primary types of slope movement.',
      ),
      CategoryTopic(
        title: 'High-Risk Areas',
        detail:
            'Steep hillsides, canyon bottoms, drainage channels, and recently cut road embankments face higher risk.',
      ),
    ],
  ),
  LandslideCategory(
    id: 'warning_signs',
    title: 'Warning Signs',
    subtitle: 'Early visual and audible clues of slope instability.',
    icon: Icons.warning_amber_rounded,
    accentColor: SafetyColors.riskCaution,
    topics: [
      CategoryTopic(
        title: 'Cracks & Bulges',
        detail:
            'Look for new cracks in soil, pavement, foundations, or retaining walls, and bulging earth at the base of slopes.',
      ),
      CategoryTopic(
        title: 'Leaning Structures',
        detail:
            'Tilting trees, utility poles, fences, or doors and windows that suddenly stick can indicate shifting ground.',
      ),
      CategoryTopic(
        title: 'Water & Sound Changes',
        detail:
            'Sudden muddy runoff, new springs, or faint rumbling sounds moving closer are urgent warning signs.',
      ),
    ],
  ),
  LandslideCategory(
    id: 'causes_triggers',
    title: 'Causes & Triggers',
    subtitle: 'Natural and human factors that destabilize terrain.',
    icon: Icons.water_drop_rounded,
    accentColor: SafetyColors.riskHigh,
    topics: [
      CategoryTopic(
        title: 'Heavy Rainfall',
        detail:
            'Intense or prolonged rain saturates soil, increases weight, and reduces friction holding the slope together.',
      ),
      CategoryTopic(
        title: 'Earthquakes',
        detail:
            'Seismic shaking can abruptly fracture weak rock layers and trigger widespread slope failures.',
      ),
      CategoryTopic(
        title: 'Human Activity',
        detail:
            'Deforestation, poor drainage, leaking pipes, and steep excavation weaken natural slope stability.',
      ),
    ],
  ),
  LandslideCategory(
    id: 'preparedness',
    title: 'Preparedness',
    subtitle: 'How to prepare before a landslide occurs.',
    icon: Icons.shield_rounded,
    accentColor: SafetyColors.riskSafe,
    topics: [
      CategoryTopic(
        title: 'Emergency Kit',
        detail:
            'Pack water, non-perishable food, flashlight, first-aid supplies, whistle, and important documents.',
      ),
      CategoryTopic(
        title: 'Evacuation Routes',
        detail:
            'Identify at least two safe routes leading to higher ground away from valleys and drainage paths.',
      ),
      CategoryTopic(
        title: 'Drainage Maintenance',
        detail:
            'Keep gutters, ditches, and culverts clear of debris so rainwater flows safely away from slopes.',
      ),
    ],
  ),
  LandslideCategory(
    id: 'emergency_response',
    title: 'Emergency Response',
    subtitle: 'Immediate actions during and after a landslide.',
    icon: Icons.sos_rounded,
    accentColor: SafetyColors.riskCritical,
    topics: [
      CategoryTopic(
        title: 'Evacuate Immediately',
        detail:
            'If you hear rumbling or see debris moving, leave at once. Do not stop to collect belongings.',
      ),
      CategoryTopic(
        title: 'Avoid Debris Paths',
        detail:
            'Move sideways out of the path of the slide toward higher, stable ground rather than downhill.',
      ),
      CategoryTopic(
        title: 'After the Slide',
        detail:
            'Stay clear of the slide zone due to secondary failures, watch for downed power lines, and follow official guidance.',
      ),
    ],
  ),
];

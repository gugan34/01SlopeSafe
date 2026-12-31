import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class RealLifeExample {
  const RealLifeExample({
    required this.title,
    required this.tag,
    required this.situation,
    required this.safetyLesson,
    required this.actionTaken,
    required this.icon,
    required this.color,
  });

  final String title;
  final String tag;
  final String situation;
  final String safetyLesson;
  final String actionTaken;
  final IconData icon;
  final Color color;
}

const List<RealLifeExample> realLifeExamples = [
  RealLifeExample(
    title: 'Curved Crack on a Hillside Road',
    tag: 'Tension Crack',
    situation:
        'During two days of heavy rain, a commuter noticed a fresh curved crack across the shoulder of a hillside road.',
    safetyLesson:
        'Curved cracks near the top of a slope are a classic early sign that soil is starting to pull downhill.',
    actionTaken:
        'They avoided parking near the edge, took a photo from a safe spot, and reported the crack to local road authorities.',
    icon: Icons.report_problem_rounded,
    color: SafetyColors.riskCaution,
  ),
  RealLifeExample(
    title: 'Clear Stream Turning Muddy',
    tag: 'Debris Flow',
    situation:
        'A family living near a hillside stream saw the water suddenly turn thick and brown while rain was still falling heavily.',
    safetyLesson:
        'Sudden muddy runoff or a drop in water level can mean debris is moving or blocking the channel upstream.',
    actionTaken:
        'They moved to higher ground away from the stream bank and alerted neighbors living downhill.',
    icon: Icons.water_drop_rounded,
    color: SafetyColors.riskCritical,
  ),
  RealLifeExample(
    title: 'Leaning Utility Pole Outside a Shop',
    tag: 'Warning Sign',
    situation:
        'After a storm, a shopkeeper noticed a wooden electric pole leaning toward the valley with sagging wires.',
    safetyLesson:
        'Shifting topsoil slowly tilts poles, fences, and trees before a larger slide happens.',
    actionTaken:
        'Customers were kept clear of the area and the power company was called to inspect the slope.',
    icon: Icons.park_rounded,
    color: SafetyColors.riskHigh,
  ),
  RealLifeExample(
    title: 'Blocked Drain Behind a Retaining Wall',
    tag: 'Retaining Wall',
    situation:
        'A homeowner checked their backyard wall after monsoon rain and saw water pooling behind the wall instead of draining out.',
    safetyLesson:
        'Clogged weep holes trap heavy water behind retaining walls, pushing them outward until they fail.',
    actionTaken:
        'They safely cleared leaves from the outlet pipes and directed roof runoff away from the slope.',
    icon: Icons.plumbing_rounded,
    color: SafetyColors.riskSafe,
  ),
  RealLifeExample(
    title: 'Steep Cut Slope on a Highway',
    tag: 'Rockfall',
    situation:
        'A driver noticed loose pebbles bouncing onto the road beside a steep rock cliff right after a heavy shower.',
    safetyLesson:
        'Small falling pebbles often precede larger rocks breaking loose from wet, fractured cliffs.',
    actionTaken:
        'They slowed down safely, did not stop beneath the cliff face, and warned local traffic control.',
    icon: Icons.terrain_rounded,
    color: SafetyColors.primarySlate,
  ),
];

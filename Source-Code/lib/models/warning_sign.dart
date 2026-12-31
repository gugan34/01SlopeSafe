import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class WarningSignTopic {
  const WarningSignTopic({
    required this.title,
    required this.shortSummary,
    required this.severity,
    required this.color,
    required this.icon,
    required this.whatItMeans,
    required this.whatToLookFor,
    required this.whatToDo,
  });

  final String title;
  final String shortSummary;
  final String severity;
  final Color color;
  final IconData icon;
  final String whatItMeans;
  final List<String> whatToLookFor;
  final List<String> whatToDo;
}

const List<WarningSignTopic> warningSignTopics = [
  WarningSignTopic(
    title: 'New Cracks in Ground or Walls',
    shortSummary: 'Fresh lines opening in soil, roads, or house walls.',
    severity: 'HIGH',
    color: SafetyColors.riskHigh,
    icon: Icons.report_problem_rounded,
    whatItMeans:
        'Cracks appear when heavy, wet soil begins pulling downhill. Wider or growing cracks mean the slope is actively moving.',
    whatToLookFor: [
      'New cracks on driveways, roads, or hillside paths.',
      'Gaps opening where a retaining wall meets the ground.',
      'Cracks in plaster, brick walls, or building foundations.',
    ],
    whatToDo: [
      'Stay away from the cracked edge of the slope.',
      'Take photos safely from a distance to track if cracks grow.',
      'Alert local authorities and prepare to leave if rain continues.',
    ],
  ),
  WarningSignTopic(
    title: 'Leaning Trees, Poles or Fences',
    shortSummary: 'Straight objects suddenly tilting toward the valley.',
    severity: 'MODERATE',
    color: SafetyColors.riskCaution,
    icon: Icons.park_rounded,
    whatItMeans:
        'When the upper layer of soil shifts slowly downhill, it tips trees, utility poles, and fences sideways.',
    whatToLookFor: [
      'Trees leaning downhill that used to stand straight.',
      'Tilted electric poles or sagging overhead wires.',
      'Fences or stone walls bowing outward at the bottom.',
    ],
    whatToDo: [
      'Avoid standing or parking underneath leaning trees or wires.',
      'Report tilted power poles to the utility company right away.',
      'Monitor the slope closely during heavy rainfall.',
    ],
  ),
  WarningSignTopic(
    title: 'Sudden Muddy Water or New Springs',
    shortSummary: 'Clear streams turning brown or water bursting from dry ground.',
    severity: 'HIGH',
    color: SafetyColors.primarySlate,
    icon: Icons.water_drop_rounded,
    whatItMeans:
        'Muddy runoff means soil is washing out fast. New springs show underground water pressure is building inside the slope.',
    whatToLookFor: [
      'A clear hillside stream suddenly turning thick and muddy.',
      'Water trickling out of a slope where the ground was dry.',
      'Streams stopping suddenly — debris may be blocking them uphill.',
    ],
    whatToDo: [
      'Move away from stream banks and drainage channels.',
      'Warn neighbors downhill if a stream suddenly dries up or turns muddy.',
      'Be ready to evacuate to higher ground immediately.',
    ],
  ),
  WarningSignTopic(
    title: 'Sticking Doors & Windows',
    shortSummary: 'Frames shifting so doors or windows jam suddenly.',
    severity: 'MODERATE',
    color: SafetyColors.riskCaution,
    icon: Icons.door_front_door_outlined,
    whatItMeans:
        'Slow ground movement beneath a home can twist door and window frames out of shape before big cracks are visible outside.',
    whatToLookFor: [
      'Doors that suddenly stick or swing open on their own.',
      'Windows that become hard to slide or lock.',
      'Small gaps appearing between walls and ceilings.',
    ],
    whatToDo: [
      'Check around the outside of the building for slope cracks.',
      'Move essential items and family plans into readiness.',
      'Seek a safety inspection before staying during heavy storms.',
    ],
  ),
  WarningSignTopic(
    title: 'Rumbling or Cracking Sounds',
    shortSummary: 'Low roaring or snapping noises coming from the hillside.',
    severity: 'CRITICAL',
    color: SafetyColors.riskCritical,
    icon: Icons.volume_up_rounded,
    whatItMeans:
        'A low rumbling sound that grows louder often means rocks, mud, and trees are already sliding downhill toward you.',
    whatToLookFor: [
      'A faint rumble like a distant train or heavy truck.',
      'Sharp cracking sounds as tree roots or rocks break.',
      'Vibrations felt through the floor or ground.',
    ],
    whatToDo: [
      'Leave the area immediately — do not stop to pack.',
      'Move sideways away from the slide path toward higher ground.',
      'Call emergency services once you reach a safe location.',
    ],
  ),
];

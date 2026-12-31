import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/responsive.dart';
import '../models/landslide_category.dart';
import '../theme/app_theme.dart';
import '../widgets/safety_status_card.dart';
import 'after_landslide_screen.dart';
import 'before_landslide_screen.dart';
import 'category_detail_screen.dart';
import 'causes_screen.dart';
import 'during_landslide_screen.dart';
import 'glossary_screen.dart';
import 'landslide_types_screen.dart';
import 'real_life_examples_screen.dart';
import 'warning_signs_screen.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  void _openCategory(BuildContext context, LandslideCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryDetailScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = Responsive.isTabletOrLarger(context);

    final cards = landslideCategories
        .map((category) => SafetyStatusCard(
              title: category.title,
              subtitle: category.subtitle,
              icon: category.icon,
              accentColor: category.accentColor,
              onTap: () => _openCategory(context, category),
            ))
        .toList();

    return ListView(
      children: [
        ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Landslide Categories',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'Select a category to explore safety guides and response steps.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              if (isWide)
                GridView(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: AppConstants.spaceSm,
                    crossAxisSpacing: AppConstants.spaceSm,
                    mainAxisExtent: 188,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: cards,
                )
              else
                Column(
                  children: [
                    for (final card in cards) ...[
                      card,
                      const SizedBox(height: AppConstants.spaceSm),
                    ],
                  ],
                ),
              const SizedBox(height: AppConstants.spaceLg),
              Text(
                'Reference',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Landslide Glossary',
                subtitle: 'Look up key emergency and geological terms.',
                icon: Icons.auto_stories_outlined,
                accentColor: SafetyColors.primarySlate,
                badgeText: 'TERMS',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const GlossaryScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Early Warning Signs',
                subtitle: 'Learn the warning clues in simple English.',
                icon: Icons.warning_amber_rounded,
                accentColor: SafetyColors.riskCaution,
                badgeText: 'GUIDE',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const WarningSignsScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Types of Landslides',
                subtitle: 'Explore falls, topples, slides, spreads, and flows.',
                icon: Icons.landscape_rounded,
                accentColor: SafetyColors.riskHigh,
                badgeText: 'VISUAL',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const LandslideTypesScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Causes & Risk Factors',
                subtitle: 'Understand heavy rain, earthquakes, deforestation, and construction.',
                icon: Icons.construction_rounded,
                accentColor: SafetyColors.riskCaution,
                badgeText: 'RISK',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CausesScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Before a Landslide',
                subtitle: 'Family plans, go-bag kits, evacuation routes, and alerts.',
                icon: Icons.shield_outlined,
                accentColor: SafetyColors.riskSafe,
                badgeText: 'PREPARE',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const BeforeLandslideScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'During a Landslide',
                subtitle: 'Step-by-step actions to stay safe when a slide starts.',
                icon: Icons.directions_run_rounded,
                accentColor: SafetyColors.riskCritical,
                badgeText: 'ACT NOW',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DuringLandslideScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'After a Landslide',
                subtitle: 'Stay clear, check injuries, avoid utilities, and report hazards.',
                icon: Icons.health_and_safety_outlined,
                accentColor: SafetyColors.primarySlate,
                badgeText: 'RECOVERY',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const AfterLandslideScreen(),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              SafetyStatusCard(
                title: 'Real-Life Examples',
                subtitle: 'Everyday situations showing landslide safety in action.',
                icon: Icons.public_rounded,
                accentColor: SafetyColors.accentAmber,
                badgeText: 'STORIES',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const RealLifeExamplesScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

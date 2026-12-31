import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/responsive.dart';
import '../models/landslide_category.dart';
import '../widgets/safety_status_card.dart';
import 'category_detail_screen.dart';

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
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: AppConstants.spaceSm,
                  crossAxisSpacing: AppConstants.spaceSm,
                  childAspectRatio: 2.6,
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
            ],
          ),
        ),
      ],
    );
  }
}

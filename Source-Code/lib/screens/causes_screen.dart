import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/risk_factor.dart';
import '../widgets/safety_status_card.dart';

class CausesScreen extends StatelessWidget {
  const CausesScreen({super.key});

  void _showFactorDetail(BuildContext context, RiskFactor factor) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spaceLg,
            0,
            AppConstants.spaceLg,
            AppConstants.spaceLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: factor.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(factor.icon, color: factor.color, size: 28),
                  ),
                  const SizedBox(width: AppConstants.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          factor.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          factor.type,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: factor.color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Text(
                'Why It Raises Risk',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                factor.explanation,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: factor.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, color: factor.color, size: 20),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        factor.howToReduceRisk,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Causes & Risk Factors',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          ResponsiveContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What Triggers Landslides',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Tap any natural trigger or human factor below to read why it raises slope risk.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                for (final factor in riskFactors) ...[
                  SafetyStatusCard(
                    title: factor.title,
                    subtitle: factor.shortSummary,
                    icon: factor.icon,
                    accentColor: factor.color,
                    badgeText: factor.type,
                    onTap: () => _showFactorDetail(context, factor),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

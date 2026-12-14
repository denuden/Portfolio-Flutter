import 'package:flutter/material.dart';
import 'package:portfolio/theme/theme.dart';

/// A contribution that isn't an app (releases, mentoring), shown above the
/// work list with a big number and an amber border so it stands apart.
class WorkStatCard extends StatelessWidget {
  final String label;
  final String stat;
  final String description;
  final List<String> skills;

  const WorkStatCard({
    super.key,
    required this.label,
    required this.stat,
    required this.description,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(width: 1.5, color: AppColors.amber),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Text(
            label.toUpperCase(),
            style: AppText.techMeta.copyWith(color: AppColors.amberDeep),
          ),
          Text(
            stat,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            description,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.inkSoft),
          ),
          Text(
            skills.join(' · '),
            style: AppText.techMeta.copyWith(color: AppColors.amberDeep),
          ),
        ],
      ),
    );
  }
}

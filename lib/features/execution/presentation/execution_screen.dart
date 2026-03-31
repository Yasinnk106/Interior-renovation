import 'package:atelier_home/core/data/app_data.dart';
import 'package:atelier_home/core/models/app_models.dart';
import 'package:atelier_home/core/widgets/atelier_widgets.dart';
import 'package:flutter/material.dart';

class ExecutionScreen extends StatelessWidget {
  const ExecutionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final executionFeatures = featuresForArea(FeatureArea.execution);
    final progressGallery = renovationProgressImages
        .toList(growable: false);

    return AtelierPageLayout(
      eyebrow: 'Delivery',
      title: 'Budgets, timelines, hires, and quality gates.',
      subtitle:
          'This tab turns design approval into a real project execution system with accountability.',
      trailing: const Icon(Icons.timeline_rounded),
      children: [
        AtelierSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AtelierSectionHeader(
                title: 'Budget tracking automation',
                subtitle:
                    'Actual spend, change orders, and final variance stay visible while the timeline updates.',
              ),
              const SizedBox(height: 18),
              ...budgetLines.map(
                (line) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: BudgetRow(
                    title: line.title,
                    amount: line.amount,
                    progress: line.progress,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FeatureGrid(features: executionFeatures),
        const SizedBox(height: 24),
        const AtelierSectionHeader(
          title: 'Project timeline',
          subtitle:
              'Milestone planning, contractor hiring, and quality inspection are grouped into one schedule.',
        ),
        const SizedBox(height: 12),
        AtelierSurface(
          child: Column(
            children: timelineSteps
                .map(
                  (step) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: TimelineTile(step: step),
                  ),
                )
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: 24),
        const AtelierSectionHeader(
          title: 'Renovation progress references',
          subtitle:
              'Execution stays visual too, with on-site renovation stages for prep, framing, fit-out, and inspection context.',
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: progressGallery.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final image = progressGallery[index];
              return EditorialImageCard(
                title: image.title,
                caption: image.caption,
                imageUrl: image.imageUrl,
              );
            },
          ),
        ),
      ],
    );
  }
}

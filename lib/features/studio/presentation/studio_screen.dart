import 'package:atelier_home/core/data/app_data.dart';
import 'package:atelier_home/core/models/app_models.dart';
import 'package:atelier_home/core/widgets/atelier_widgets.dart';
import 'package:flutter/material.dart';

class StudioScreen extends StatelessWidget {
  const StudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studioFeatures = featuresForArea(FeatureArea.studio);

    return AtelierPageLayout(
      eyebrow: 'Studio',
      title: 'Design intelligence and immersive review.',
      subtitle:
          'Consultation, AI ideation, 3D review, AR placement, VR walkthroughs, and preference learning all sit here.',
      trailing: const Icon(Icons.auto_awesome_rounded),
      children: [
        AtelierSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AtelierSectionHeader(
                title: 'Concept command center',
                subtitle:
                    'The design team sees what the client wants, what the room allows, and what the budget can support.',
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  StatusPill(
                    icon: Icons.design_services_rounded,
                    label: 'Consultation brief locked',
                  ),
                  StatusPill(
                    icon: Icons.auto_awesome_rounded,
                    label: 'AI style board ready',
                  ),
                  StatusPill(
                    icon: Icons.psychology_alt_rounded,
                    label: 'Taste learning synced',
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FeatureGrid(features: studioFeatures),
        const SizedBox(height: 24),
        const AtelierSectionHeader(
          title: 'Room concepts',
          subtitle:
              'Use these editorial cards to stage 3D visualization, AR preview, and VR walkthrough handoffs.',
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 260,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: roomConcepts.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final concept = roomConcepts[index];
              return EditorialImageCard(
                width: 240,
                height: 260,
                title: concept.title,
                caption: concept.detail,
                imageUrl: concept.imageUrl,
              );
            },
          ),
        ),
      ],
    );
  }
}

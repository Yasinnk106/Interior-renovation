import 'package:atelier_home/core/data/app_data.dart';
import 'package:atelier_home/core/models/app_models.dart';
import 'package:atelier_home/core/widgets/atelier_widgets.dart';
import 'package:flutter/material.dart';

class SourcingScreen extends StatelessWidget {
  const SourcingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sourcingFeatures = featuresForArea(FeatureArea.sourcing);
    final featuredInspiration = inspirationImages
        .take(10)
        .toList(growable: false);
    final renovationGallery = renovationShowcaseImages
        .take(6)
        .toList(growable: false);

    return AtelierPageLayout(
      eyebrow: 'Source',
      title: 'Materials, vendors, furniture, and connected living.',
      subtitle:
          'Everything tied to procurement and handoff quality is kept in one warm, visual sourcing workspace.',
      trailing: const Icon(Icons.texture_rounded),
      children: [
        AtelierSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AtelierSectionHeader(
                title: 'Vendor coordination platform',
                subtitle:
                    'Track samples, deliveries, sustainable swaps, and smart-home readiness without leaving the app.',
              ),
              const SizedBox(height: 16),
              ...vendorTasks.map(
                (task) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TaskTile(task: task),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FeatureGrid(features: sourcingFeatures),
        const SizedBox(height: 24),
        const AtelierSectionHeader(
          title: 'Furniture and finish direction',
          subtitle:
              'These image-led references keep material selection and furniture sourcing aligned with the design language.',
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: featuredInspiration.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final image = featuredInspiration[index];
              return EditorialImageCard(
                title: image.title,
                caption: image.caption,
                imageUrl: image.imageUrl,
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        const AtelierSectionHeader(
          title: 'Renovation references',
          subtitle:
              'Extra bathroom, kitchen, stair, and joinery visuals keep sourcing conversations more tangible.',
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = constraints.maxWidth > 760
                ? (constraints.maxWidth - 12) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: renovationGallery
                  .map(
                    (image) => EditorialImageCard(
                      width: cardWidth,
                      height: 240,
                      title: image.title,
                      caption: image.caption,
                      imageUrl: image.imageUrl,
                    ),
                  )
                  .toList(growable: false),
            );
          },
        ),
      ],
    );
  }
}

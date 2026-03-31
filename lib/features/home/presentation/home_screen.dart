import 'package:atelier_home/app/theme/app_theme.dart';
import 'package:atelier_home/core/data/app_data.dart';
import 'package:atelier_home/core/widgets/atelier_widgets.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onSelectTab});

  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heroImageTag = 'hero-image-$heroImageUrl';
    final featuredInspiration = inspirationImages
        .take(10)
        .toList(growable: false);
    final extendedInspiration = inspirationImages
        .skip(6)
        .take(10)
        .toList(growable: false);
    final progressGallery = renovationProgressImages
        .take(4)
        .toList(growable: false);

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.grid_view_rounded),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0E8DD),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.notifications_none_rounded, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        '20 features active',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Atelier Home',
              style: theme.textTheme.bodyMedium?.copyWith(
                letterSpacing: 1.2,
                color: AppColors.accent,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Design your next\nrenovation with clarity.',
              style: theme.textTheme.displayMedium,
            ),
            const SizedBox(height: 10),
            Text(
              'The original editorial dashboard stays as the front door, now backed by a full multi-tab product shell.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => openFullscreenImageViewer(
                context: context,
                imageUrl: heroImageUrl,
                title: 'Atelier Home Signature Interior',
                caption:
                    'A full-room editorial reference for consultation, visualization, and premium renovation planning.',
                heroTag: heroImageTag,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Stack(
                  children: [
                    SizedBox(
                      height: 420,
                      width: double.infinity,
                      child: Hero(
                        tag: heroImageTag,
                        child: const Material(
                          type: MaterialType.transparency,
                          child: AtelierNetworkImage(
                            imageUrl: heroImageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.08),
                              Colors.black.withValues(alpha: 0.58),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 22,
                      right: 22,
                      bottom: 22,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Modern interior planning',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Consult, visualize, budget, source, and support from one app.',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontSize: 34,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Every requested standard and advanced feature is now surfaced in the navigation flow below.',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => onSelectTab(1),
                              child: const Text('Open studio'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            AtelierSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Project snapshot',
                        style: theme.textTheme.titleLarge,
                      ),
                      const Spacer(),
                      Text(
                        'Week 04',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: dashboardChips
                        .map(
                          (chip) =>
                              StatusPill(label: chip.label, icon: chip.icon),
                        )
                        .toList(growable: false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 24),
            AtelierSectionHeader(
              title: 'Interior inspiration',
              subtitle: 'Keep the same warm editorial direction you liked.',
              action: TextButton(
                onPressed: () => onSelectTab(3),
                child: const Text('Open sourcing'),
              ),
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
              title: 'More Interior Work',
              subtitle:
                  'More lounges, kitchens, bedrooms, staircases, bathrooms, and workspace references for customers to browse.',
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
                  children: extendedInspiration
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
            const SizedBox(height: 24),
            const AtelierSectionHeader(
              title: 'Renovation Directions',
              subtitle:
                  'Upgrade-focused references for kitchens, baths, millwork, halls, and living room refreshes.',
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: renovationShowcaseImages.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final image = renovationShowcaseImages[index];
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
              title: 'Site Progress Gallery',
              subtitle:
                  'Professional renovation references that show construction, prep, and fit-out stages alongside finished interiors.',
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
        ),
      ),
    );
  }
}

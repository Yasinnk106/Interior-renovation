import 'package:atelier_home/app/theme/app_theme.dart';
import 'package:atelier_home/core/models/app_models.dart';
import 'package:flutter/material.dart';

void openFullscreenImageViewer({
  required BuildContext context,
  required String imageUrl,
  required String title,
  required String caption,
  required String heroTag,
}) {
  Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, secondaryAnimation) {
        return _FullscreenImageViewerPage(
          imageUrl: imageUrl,
          title: title,
          caption: caption,
          heroTag: heroTag,
        );
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        return FadeTransition(
          opacity: curved,
          child: child,
        );
      },
    ),
  );
}

class AtelierPageLayout extends StatelessWidget {
  const AtelierPageLayout({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.children,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        eyebrow.toUpperCase(),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          letterSpacing: 1.2,
                          color: AppColors.accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(title, style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Text(subtitle, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 16), trailing!],
              ],
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class AtelierSurface extends StatelessWidget {
  const AtelierSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white.withValues(alpha: 0.82), AppColors.surface],
          ),
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class AtelierSectionHeader extends StatelessWidget {
  const AtelierSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(subtitle, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        if (action != null) ...[const SizedBox(width: 16), action!],
      ],
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0E8DD),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppColors.accent),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.text,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key, required this.features});

  final List<AppFeature> features;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 760;
        final cardWidth = isWide
            ? (constraints.maxWidth - 12) / 2
            : constraints.maxWidth;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: features
              .map(
                (feature) => SizedBox(
                  width: cardWidth,
                  child: FeatureCard(feature: feature),
                ),
              )
              .toList(growable: false),
        );
      },
    );
  }
}

class FeatureCard extends StatelessWidget {
  const FeatureCard({super.key, required this.feature});

  final AppFeature feature;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AtelierSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: feature.tint.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(feature.icon, color: feature.tint),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: feature.isAdvanced
                      ? const Color(0xFFF4ECE4)
                      : const Color(0xFFEFE7DC),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  feature.isAdvanced ? 'Advanced' : 'Standard',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: feature.tint,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(feature.title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(feature.description, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class EditorialImageCard extends StatelessWidget {
  const EditorialImageCard({
    super.key,
    required this.title,
    required this.caption,
    required this.imageUrl,
    this.width = 170,
    this.height = 220,
  });

  final String title;
  final String caption;
  final String imageUrl;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heroTag = 'editorial-image-$imageUrl';

    return GestureDetector(
      onTap: () => openFullscreenImageViewer(
        context: context,
        imageUrl: imageUrl,
        title: title,
        caption: caption,
        heroTag: heroTag,
      ),
      child: SizedBox(
        width: width,
        height: height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: heroTag,
                child: Material(
                  type: MaterialType.transparency,
                  child: AtelierNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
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
                        Colors.black.withValues(alpha: 0.04),
                        Colors.black.withValues(alpha: 0.58),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      caption,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.88),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AtelierNetworkImage extends StatelessWidget {
  const AtelierNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
  });

  final String imageUrl;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: fit,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded) {
          return child;
        }

        return AnimatedOpacity(
          opacity: frame == null ? 0 : 1,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: child,
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(color: AppColors.accentSoft);
      },
    );
  }
}

class _FullscreenImageViewerPage extends StatefulWidget {
  const _FullscreenImageViewerPage({
    required this.imageUrl,
    required this.title,
    required this.caption,
    required this.heroTag,
  });

  final String imageUrl;
  final String title;
  final String caption;
  final String heroTag;

  @override
  State<_FullscreenImageViewerPage> createState() =>
      _FullscreenImageViewerPageState();
}

class _FullscreenImageViewerPageState extends State<_FullscreenImageViewerPage> {
  late final TransformationController _transformationController;
  double _dragOffset = 0;
  double _currentScale = 1;

  bool get _canDismissWithSwipe => _currentScale <= 1.02;

  @override
  void initState() {
    super.initState();
    _transformationController = TransformationController();
    _transformationController.addListener(_handleTransform);
  }

  @override
  void dispose() {
    _transformationController.removeListener(_handleTransform);
    _transformationController.dispose();
    super.dispose();
  }

  void _handleTransform() {
    final scale = _transformationController.value.getMaxScaleOnAxis();

    if ((scale - _currentScale).abs() < 0.01) {
      return;
    }

    setState(() {
      _currentScale = scale;
    });
  }

  void _handleVerticalDragUpdate(DragUpdateDetails details) {
    if (!_canDismissWithSwipe) {
      return;
    }

    setState(() {
      _dragOffset += details.primaryDelta ?? 0;
    });
  }

  void _handleVerticalDragEnd(DragEndDetails details) {
    if (!_canDismissWithSwipe) {
      return;
    }

    final velocity = details.primaryVelocity?.abs() ?? 0;

    if (_dragOffset.abs() > 150 || velocity > 900) {
      Navigator.of(context).pop();
      return;
    }

    setState(() {
      _dragOffset = 0;
    });
  }

  void _resetZoom() {
    _transformationController.value = Matrix4.identity();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dismissalProgress = (_dragOffset.abs() / 220).clamp(0.0, 1.0);
    final backgroundOpacity = 0.94 - (dismissalProgress * 0.42);
    final imageScale = 1 - (dismissalProgress * 0.05);

    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: backgroundOpacity),
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).pop(),
            ),
          ),
          SafeArea(
            child: Stack(
              children: [
                Center(
                  child: GestureDetector(
                    onDoubleTap: _currentScale > 1.02 ? _resetZoom : null,
                    onVerticalDragUpdate: _handleVerticalDragUpdate,
                    onVerticalDragEnd: _handleVerticalDragEnd,
                    child: Transform.translate(
                      offset: Offset(0, _dragOffset),
                      child: Transform.scale(
                        scale: imageScale,
                        child: Hero(
                          tag: widget.heroTag,
                          child: Material(
                            type: MaterialType.transparency,
                            child: InteractiveViewer(
                              transformationController:
                                  _transformationController,
                              minScale: 1,
                              maxScale: 4,
                              panEnabled: _currentScale > 1.02,
                              clipBehavior: Clip.none,
                              child: AtelierNetworkImage(
                                imageUrl: widget.imageUrl,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 16,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 24,
                  child: AnimatedOpacity(
                    opacity: _currentScale > 1.02 ? 0 : 1 - dismissalProgress,
                    duration: const Duration(milliseconds: 160),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.38),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              widget.caption,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withValues(alpha: 0.84),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Pinch to zoom. Swipe down to close.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BudgetRow extends StatelessWidget {
  const BudgetRow({
    super.key,
    required this.title,
    required this.amount,
    required this.progress,
  });

  final String title;
  final String amount;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
            Text(
              amount,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.text,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: AppColors.accentSoft,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
          ),
        ),
      ],
    );
  }
}

class TimelineTile extends StatelessWidget {
  const TimelineTile({super.key, required this.step});

  final TimelineStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4),
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: step.isComplete ? AppColors.accent : Colors.transparent,
            border: Border.all(
              color: step.isComplete ? AppColors.accent : AppColors.muted,
              width: 2,
            ),
          ),
          child: step.isComplete
              ? const Icon(Icons.check, size: 11, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(step.title, style: theme.textTheme.titleMedium),
                  ),
                  Text(step.date, style: theme.textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 6),
              Text(step.caption, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task});

  final TaskItem task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F1E8),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(task.caption, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              task.status,
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

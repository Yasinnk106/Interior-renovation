import 'package:atelier_home/app/theme/app_theme.dart';
import 'package:atelier_home/features/care/presentation/care_screen.dart';
import 'package:atelier_home/features/execution/presentation/execution_screen.dart';
import 'package:atelier_home/features/home/presentation/home_screen.dart';
import 'package:atelier_home/features/sourcing/presentation/sourcing_screen.dart';
import 'package:atelier_home/features/studio/presentation/studio_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final pages = <Widget>[
      HomeScreen(onSelectTab: _updateIndex),
      const StudioScreen(),
      const ExecutionScreen(),
      const SourcingScreen(),
      CareScreen(onLogout: widget.onLogout),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: appSystemOverlayStyle,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            const Positioned.fill(
              child: ColoredBox(color: AppColors.background),
            ),
            const _BackgroundGlow(
              top: 220,
              right: -120,
              color: Color(0x22B88276),
              size: 320,
            ),
            const _BackgroundGlow(
              bottom: 40,
              left: -100,
              color: Color(0x226E7862),
              size: 280,
            ),
            if (topInset > 0)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: topInset,
                child: const ColoredBox(color: AppColors.background),
              ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 320),
              child: KeyedSubtree(
                key: ValueKey(_currentIndex),
                child: pages[_currentIndex],
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Transform.translate(
            offset: const Offset(0, 8),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: NavigationBar(
                  selectedIndex: _currentIndex,
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  indicatorColor: AppColors.accentSoft,
                  onDestinationSelected: _updateIndex,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.auto_awesome_outlined),
                      selectedIcon: Icon(Icons.auto_awesome_rounded),
                      label: 'Studio',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.timeline_outlined),
                      selectedIcon: Icon(Icons.timeline_rounded),
                      label: 'Delivery',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.texture_outlined),
                      selectedIcon: Icon(Icons.texture_rounded),
                      label: 'Source',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.support_agent_outlined),
                      selectedIcon: Icon(Icons.support_agent_rounded),
                      label: 'Care',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _updateIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }
}

class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow({
    this.top,
    this.right,
    this.bottom,
    this.left,
    required this.color,
    required this.size,
  });

  final double? top;
  final double? right;
  final double? bottom;
  final double? left;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [color, Colors.transparent]),
          ),
        ),
      ),
    );
  }
}

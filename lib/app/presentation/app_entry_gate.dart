import 'package:atelier_home/app/presentation/app_shell.dart';
import 'package:atelier_home/features/auth/presentation/sign_in_screen.dart';
import 'package:flutter/material.dart';

class AppEntryGate extends StatefulWidget {
  const AppEntryGate({super.key});

  @override
  State<AppEntryGate> createState() => _AppEntryGateState();
}

class _AppEntryGateState extends State<AppEntryGate> {
  bool _isAuthenticated = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 420),
      reverseDuration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      child: _isAuthenticated
          ? KeyedSubtree(
              key: ValueKey('app-shell'),
              child: AppShell(onLogout: _exitApp),
            )
          : KeyedSubtree(
              key: const ValueKey('sign-in-screen'),
              child: SignInScreen(onAuthenticated: _enterApp),
            ),
    );
  }

  void _enterApp() {
    setState(() {
      _isAuthenticated = true;
    });
  }

  void _exitApp() {
    setState(() {
      _isAuthenticated = false;
    });
  }
}

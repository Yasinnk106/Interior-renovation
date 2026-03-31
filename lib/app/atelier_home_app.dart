import 'package:atelier_home/app/presentation/app_entry_gate.dart';
import 'package:atelier_home/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AtelierHomeApp extends StatelessWidget {
  const AtelierHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Atelier Home',
      theme: buildAppTheme(),
      home: const AppEntryGate(),
    );
  }
}

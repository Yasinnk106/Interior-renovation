import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:atelier_home/app/atelier_home_app.dart';

void main() {
  testWidgets('renders sign in then opens the app shell', (tester) async {
    await tester.pumpWidget(const AtelierHomeApp());
    await tester.pump();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Preview app'), findsOneWidget);

    await tester.ensureVisible(find.text('Preview app'));
    await tester.tap(find.text('Preview app'));
    await tester.pumpAndSettle();

    expect(find.text('Atelier Home'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.auto_awesome_outlined));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('AI-powered design suggestions'), findsWidgets);

    await tester.tap(find.byIcon(Icons.timeline_outlined));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Budget tracking automation'), findsWidgets);

    await tester.tap(find.byIcon(Icons.texture_outlined));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Sustainable material sourcing'), findsWidgets);

    await tester.tap(find.byIcon(Icons.support_agent_outlined));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Energy efficiency analysis'), findsWidgets);

    await tester.ensureVisible(find.text('Log out'));
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });
}

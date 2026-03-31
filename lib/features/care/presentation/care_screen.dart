import 'package:atelier_home/core/data/app_data.dart';
import 'package:atelier_home/core/models/app_models.dart';
import 'package:atelier_home/core/widgets/atelier_widgets.dart';
import 'package:flutter/material.dart';

class CareScreen extends StatelessWidget {
  const CareScreen({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final careFeatures = featuresForArea(FeatureArea.care);

    return AtelierPageLayout(
      eyebrow: 'Care',
      title: 'Aftercare, warranty, and efficiency insights.',
      subtitle:
          'The product does not stop at handover. Support, warranty, and long-term performance stay visible here.',
      trailing: const Icon(Icons.support_agent_rounded),
      children: [
        AtelierSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AtelierSectionHeader(
                title: 'Support center',
                subtitle:
                    'Warranty management, post-service support, and energy efficiency analysis stay tied to the same project record.',
              ),
              const SizedBox(height: 16),
              ...supportTickets.map(
                (task) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TaskTile(task: task),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        AtelierSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AtelierSectionHeader(
                title: 'Account access',
                subtitle:
                    'Leave the project workspace securely and return to the sign-in screen when needed.',
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F1E8),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        color: Color(0xFF8B6A4E),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Log out of Atelier Home',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Return to the secure sign-in screen for another client or project session.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    OutlinedButton(
                      onPressed: onLogout,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFDCCFBF)),
                      ),
                      child: const Text('Log out'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FeatureGrid(features: careFeatures),
      ],
    );
  }
}

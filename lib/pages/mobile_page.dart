import 'package:flutter/material.dart';
import 'package:wally/widgets/ad_slot.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/section.dart';
import 'package:wally/widgets/responsive.dart';

class MobilePage extends StatelessWidget {
  const MobilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Section(
              title: 'Wally Paper for Mobile',
              subtitle:
                  'Pocket capture with instant sync. Minimal monochrome cards keep ideas fast and usable.',
              child: _MobileHero(),
            ),
            Section(
              title: 'Built for fast capture',
              subtitle:
                  'One-hand navigation, voice capture, and a monochrome feed that keeps the signal high.',
              child: _MobileFeatures(),
            ),
            Section(
              title: 'Ad placements',
              subtitle:
                  'In-feed placements and lockscreen-style panels keep ads readable without friction.',
              child: _MobileAds(),
            ),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _MobileHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Wrap(
        spacing: 24,
        runSpacing: 16,
        children: [
          SizedBox(
            width: compact ? double.infinity : 360,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Capture on the move.',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Dictate, swipe, and tag in seconds. Wally Paper keeps your pocket notes clear and synced to every screen.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF4C4C4C),
                      ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: compact ? double.infinity : 360,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SpecLine(label: 'Capture', value: 'Voice + quick tags'),
                _SpecLine(label: 'Navigation', value: 'Thumb-first UI'),
                _SpecLine(label: 'Ads', value: 'In-feed cards'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileFeatures extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    final items = [
      _FeatureItem(
        title: 'Quick capture',
        description: 'Tap once to drop thoughts into the feed.',
      ),
      _FeatureItem(
        title: 'Offline queue',
        description: 'Notes stack locally until Supabase syncs.',
      ),
      _FeatureItem(
        title: 'Context tags',
        description: 'Auto-suggest tags for speed and clarity.',
      ),
    ];

    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: items
          .map(
            (item) => SizedBox(
              width: compact ? double.infinity : 300,
              child: item,
            ),
          )
          .toList(),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  const _FeatureItem({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4C4C4C),
                ),
          ),
        ],
      ),
    );
  }
}

class _MobileAds extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        SizedBox(
          width: compact ? double.infinity : 360,
          child: const AdSlot(label: 'AD SLOT: FEED CARD'),
        ),
        SizedBox(
          width: compact ? double.infinity : 360,
          child: const AdSlot(label: 'AD SLOT: STICKY PANEL'),
        ),
      ],
    );
  }
}

class _SpecLine extends StatelessWidget {
  const _SpecLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: const Color(0xFF6B6B6B),
                ),
          ),
          const SizedBox(width: 12),
          Text(value, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

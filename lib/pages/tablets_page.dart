import 'package:flutter/material.dart';
import 'package:wally/widgets/ad_slot.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/section.dart';
import 'package:wally/widgets/responsive.dart';

class TabletsPage extends StatelessWidget {
  const TabletsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Section(
              title: 'Wally Paper for Tablets',
              subtitle:
                  'An ink-first workspace tuned for stylus capture and swipeable collections. Monochrome layers keep sketches readable.',
              child: _TabletHero(),
            ),
            Section(
              title: 'Tablet-first tools',
              subtitle:
                  'Gesture palette, ink layers, and quick jumps between projects without leaving the canvas.',
              child: _TabletFeatures(),
            ),
            Section(
              title: 'Ad placements',
              subtitle:
                  'Edge cards and focus breaks let ads live in the margins.',
              child: _TabletAds(),
            ),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _TabletHero extends StatelessWidget {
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
                  'Ink that stays calm.',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Sketch, annotate, and drag blocks into monochrome stacks. Wally Paper keeps your handwriting readable and synced.',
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
                _SpecLine(label: 'Input', value: 'Stylus + touch'),
                _SpecLine(label: 'Navigation', value: 'Gesture shelf'),
                _SpecLine(label: 'Ads', value: 'Edge cards + breaks'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletFeatures extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    final items = [
      _FeatureItem(
        title: 'Ink layers',
        description: 'Separate sketch, annotation, and typed layers instantly.',
      ),
      _FeatureItem(
        title: 'Gesture palette',
        description: 'Swipe in tools without interrupting your drawing flow.',
      ),
      _FeatureItem(
        title: 'Offline packs',
        description: 'Bring reading lists with you, sync when back online.',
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

class _TabletAds extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        SizedBox(
          width: compact ? double.infinity : 360,
          child: const AdSlot(label: 'AD SLOT: EDGE CARD'),
        ),
        SizedBox(
          width: compact ? double.infinity : 360,
          child: const AdSlot(label: 'AD SLOT: BREAK PANEL'),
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

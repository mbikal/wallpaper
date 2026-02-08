import 'package:flutter/material.dart';
import 'package:wally/widgets/ad_slot.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/reveal.dart';
import 'package:wally/widgets/section.dart';
import 'package:wally/widgets/responsive.dart';

class ComputersPage extends StatelessWidget {
  const ComputersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Section(
              title: 'Wally Paper for Computers',
              subtitle:
                  'A long-form desk built for research, writing, and deep thinking. Multiple panes, crisp typography, and ad placements that stay out of the way.',
              child: _ComputerHero(),
            ),
            Section(
              title: 'Desktop rhythms',
              subtitle:
                  'Stack sessions on the left, focus canvas in the center, insights on the right. Keep it monochrome to stay calm.',
              child: _FeatureGrid(),
            ),
            Section(
              title: 'Ad placements',
              subtitle:
                  'Rail and footer units fit naturally in wide layouts without breaking the reading line.',
              child: _AdLayout(),
            ),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _ComputerHero extends StatelessWidget {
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
                  'Desk-grade focus.',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Use keyboard-first navigation, pinned stacks, and a monochrome palette that keeps long sessions calm.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF4C4C4C),
                      ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: compact ? double.infinity : 360,
            child: Reveal(
              delay: const Duration(milliseconds: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SpecLine(label: 'Layout', value: 'Three-pane focus'),
                  _SpecLine(label: 'Sync', value: 'Supabase live sync'),
                  _SpecLine(label: 'Ads', value: 'Right rail + footer'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    final items = [
      _FeatureItem(
        title: 'Split canvas',
        description: 'Compare notes, outlines, and references side by side.',
      ),
      _FeatureItem(
        title: 'Session recall',
        description: 'Return to the exact cursor position from last time.',
      ),
      _FeatureItem(
        title: 'Command shelf',
        description: 'Quick actions sit on a collapsed monochrome shelf.',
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

class _AdLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        SizedBox(
          width: compact ? double.infinity : 360,
          child: const AdSlot(label: 'AD SLOT: RIGHT RAIL'),
        ),
        SizedBox(
          width: compact ? double.infinity : 360,
          child: const AdSlot(label: 'AD SLOT: FOOTER BAR'),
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
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

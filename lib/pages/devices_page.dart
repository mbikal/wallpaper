import 'package:flutter/material.dart';
import 'package:wally/routes.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/device_card.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/section.dart';
import 'package:wally/widgets/responsive.dart';

class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Section(
              title: 'Wally Paper on every screen.',
              subtitle:
                  'Pick the surface that matches how you think. Each device page includes the monochrome layout, interaction model, and ad placements that fit the form factor.',
              child: _DeviceGrid(),
            ),
            _DeviceCTA(),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _DeviceGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        SizedBox(
          width: compact ? double.infinity : 320,
          height: 280,
          child: DeviceCard(
            title: 'Computers',
            description: 'Deep work layout for long sessions and multi-pane focus.',
            specs: const ['Focus splits', 'Docked ad rail', 'Macro shortcuts'],
            onTap: () => Navigator.of(context).pushNamed(WallyRoutes.computers),
          ),
        ),
        SizedBox(
          width: compact ? double.infinity : 320,
          height: 280,
          child: DeviceCard(
            title: 'Tablets',
            description: 'Sketch-first workspace with swipeable stacks.',
            specs: const ['Ink layers', 'Gesture palette', 'Offline packs'],
            onTap: () => Navigator.of(context).pushNamed(WallyRoutes.tablets),
            delay: const Duration(milliseconds: 120),
          ),
        ),
        SizedBox(
          width: compact ? double.infinity : 320,
          height: 280,
          child: DeviceCard(
            title: 'Mobile',
            description: 'Quick capture for ideas on the move.',
            specs: const ['Voice capture', 'One-hand UI', 'Ad cards'],
            onTap: () => Navigator.of(context).pushNamed(WallyRoutes.mobile),
            delay: const Duration(milliseconds: 240),
          ),
        ),
      ],
    );
  }
}

class _DeviceCTA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.pagePadding(context),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Need all three?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Wally Paper syncs every device through Supabase. Pair it with your ads to keep the stack sustainable.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF4C4C4C),
                  ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed(WallyRoutes.about),
              child: const Text('About The Stack'),
            ),
          ],
        ),
      ),
    );
  }
}

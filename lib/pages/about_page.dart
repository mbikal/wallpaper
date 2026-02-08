import 'package:flutter/material.dart';
import 'package:wally/services/supabase_service.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/section.dart';
import 'package:wally/widgets/responsive.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Section(
              title: 'About Wally Paper',
              subtitle:
                  'Wally Paper is a monochrome-first publishing system designed for ad-supported knowledge work. The stack is lightweight, synced, and built to scale without user accounts.',
              child: _AboutGrid(),
            ),
            _SupabaseStatus(),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _AboutGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    final items = [
      _AboutCard(
        title: 'Monochrome brand system',
        description: 'A single palette built for clarity across every device.',
      ),
      _AboutCard(
        title: 'Ad-first economics',
        description: 'Structured ad placements keep the product sustainable.',
      ),
      _AboutCard(
        title: 'Supabase backbone',
        description: 'Data storage and real-time sync with minimal overhead.',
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

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.title, required this.description});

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

class _SupabaseStatus extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final enabled = SupabaseService.isEnabled;
    return Padding(
      padding: Responsive.pagePadding(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: enabled ? const Color(0xFF111111) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: enabled ? Colors.transparent : const Color(0xFFE0E0E0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              enabled ? 'Supabase Connected' : 'Supabase Not Configured',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: enabled ? Colors.white : const Color(0xFF111111),
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              enabled
                  ? 'Environment keys were detected at build time. Data sync is ready.'
                  : 'Provide SUPABASE_URL and SUPABASE_ANON_KEY with --dart-define to enable sync.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: enabled
                        ? const Color(0xFFE0E0E0)
                        : const Color(0xFF4C4C4C),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

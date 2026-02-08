import 'package:flutter/material.dart';
import 'package:wally/routes.dart';
import 'package:wally/widgets/responsive.dart';

class WallyFooter extends StatelessWidget {
  const WallyFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Container(
      padding: Responsive.pagePadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wally Paper',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Monochrome thinking tools for every screen.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4C4C4C),
                ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _FooterLink(label: 'Devices', route: WallyRoutes.devices),
              _FooterLink(label: 'Computers', route: WallyRoutes.computers),
              _FooterLink(label: 'Tablets', route: WallyRoutes.tablets),
              _FooterLink(label: 'Mobile', route: WallyRoutes.mobile),
              _FooterLink(label: 'About', route: WallyRoutes.about),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'Ad-supported. Built with Supabase.',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF6B6B6B),
                    ),
              ),
              if (!compact) ...[
                const Spacer(),
                Text(
                  '© 2026 Wally Paper',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: const Color(0xFF6B6B6B),
                      ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.route});

  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.of(context).pushNamed(route),
      child: Text(label),
    );
  }
}

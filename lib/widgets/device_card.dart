import 'package:flutter/material.dart';
import 'package:wally/widgets/reveal.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({
    super.key,
    required this.title,
    required this.description,
    required this.specs,
    required this.onTap,
    this.delay = Duration.zero,
  });

  final String title;
  final String description;
  final List<String> specs;
  final VoidCallback onTap;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return Reveal(
      delay: delay,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF4C4C4C),
                      ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: specs
                      .map(
                        (spec) => Chip(
                          label: Text(spec),
                        ),
                      )
                      .toList(),
                ),
                const Spacer(),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Open',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

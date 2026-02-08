import 'package:flutter/material.dart';

class AdSlot extends StatelessWidget {
  const AdSlot({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1A1A1A), width: 1.2),
        color: const Color(0xFFFFFFFF),
      ),
      child: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: const Color(0xFF1A1A1A),
                letterSpacing: 2,
              ),
        ),
      ),
    );
  }
}

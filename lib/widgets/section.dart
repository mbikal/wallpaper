import 'package:flutter/material.dart';
import 'package:wally/widgets/responsive.dart';

class Section extends StatelessWidget {
  const Section({super.key, required this.title, this.subtitle, this.child});

  final String title;
  final String? subtitle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: Responsive.contentWidth(context),
              child: Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF4C4C4C),
                    ),
              ),
            ),
          ],
          if (child != null) ...[
            const SizedBox(height: 24),
            child!,
          ],
        ],
      ),
    );
  }
}

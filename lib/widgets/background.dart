import 'package:flutter/material.dart';

class MonoBackground extends StatelessWidget {
  const MonoBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFF2D6),
                  Color(0xFFE4F6FF),
                  Color(0xFFFFE5F0),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: CustomPaint(
            painter: _BubblePainter(),
          ),
        ),
        child,
      ],
    );
  }
}

class _BubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      const Color(0xFFFFE9A6),
      const Color(0xFFCFE7FF),
      const Color(0xFFC8F2E0),
      const Color(0xFFFFD6E8),
    ];
    final positions = [
      Offset(size.width * 0.1, size.height * 0.2),
      Offset(size.width * 0.8, size.height * 0.15),
      Offset(size.width * 0.2, size.height * 0.75),
      Offset(size.width * 0.85, size.height * 0.7),
      Offset(size.width * 0.5, size.height * 0.45),
    ];
    final radii = [
      size.shortestSide * 0.22,
      size.shortestSide * 0.18,
      size.shortestSide * 0.2,
      size.shortestSide * 0.16,
      size.shortestSide * 0.26,
    ];

    for (var i = 0; i < positions.length; i++) {
      final paint = Paint()
        ..color = colors[i % colors.length].withOpacity(0.35)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(positions[i], radii[i], paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

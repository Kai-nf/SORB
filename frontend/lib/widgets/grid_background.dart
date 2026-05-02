import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Paints the dot-grid background used throughout the app.
class GridBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gridLine
      ..strokeWidth = 1;

    const spacing = 40.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GridBackground extends StatelessWidget {
  final Widget child;
  const GridBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Solid base
        Container(color: AppColors.bgBase),

        // Grid lines
        Positioned.fill(
          child: CustomPaint(painter: GridBackgroundPainter()),
        ),

        // Radial ambient glow at top
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -1),
                radius: 1.4,
                colors: [Color(0x140064B4), Colors.transparent],
                stops: [0.0, 1.0],
              ),
            ),
          ),
        ),

        // Content
        child,
      ],
    );
  }
}

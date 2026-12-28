import 'package:flutter/material.dart';
import 'package:wedding_app/models/wedding_data.dart';

class FloralBackground extends StatelessWidget {
  final Widget child;

  const FloralBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(WeddingData.appBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Soft overlay so text and cards stay readable on the light floral image
          Container(
            color: Colors.white.withValues(alpha: 0.72),
          ),

          const Positioned.fill(
            child: CustomPaint(
              painter: ParticleSparklePainter(),
            ),
          ),

          child,
        ],
      ),
    );
  }
}

class ParticleSparklePainter extends CustomPainter {
  const ParticleSparklePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    final positions = [
      Offset(size.width * 0.15, size.height * 0.1),
      Offset(size.width * 0.85, size.height * 0.25),
      Offset(size.width * 0.1, size.height * 0.6),
      Offset(size.width * 0.9, size.height * 0.75),
      Offset(size.width * 0.5, size.height * 0.45),
      Offset(size.width * 0.75, size.height * 0.9),
    ];

    for (final pos in positions) {
      canvas.drawCircle(pos, 2.5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

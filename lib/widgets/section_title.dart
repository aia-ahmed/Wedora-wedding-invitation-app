import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final double titleFontSize;
  final double subtitleFontSize;
  final Color titleColor;
  final Color subtitleColor;

  const SectionTitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.titleFontSize = 48,
    this.subtitleFontSize = 13,
    this.titleColor = const Color(0xFF1E3A8A),
    this.subtitleColor = const Color(0xFF475569),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 30,
              height: 1,
              color: const Color(0xFFD4AF37).withValues(alpha: 0.6),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.star_rounded,
              size: 14,
              color: Color(0xFFD4AF37),
            ),
            const SizedBox(width: 10),
            Container(
              width: 30,
              height: 1,
              color: const Color(0xFFD4AF37).withValues(alpha: 0.6),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.greatVibes(
            fontSize: titleFontSize,
            color: titleColor,
            shadows: [
              Shadow(
                color: const Color(0xFF3B82F6).withValues(alpha: 0.25),
                blurRadius: 15,
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: subtitleFontSize,
            color: subtitleColor,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}
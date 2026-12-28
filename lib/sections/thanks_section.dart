// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';

class ThankYouSection extends StatelessWidget {
  final VoidCallback? onScrollToTop;

  const ThankYouSection({
    super.key,
    this.onScrollToTop,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 60,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1E3A8A).withOpacity(0.5),
              border: Border.all(
                color: const Color(0xFFD4AF37),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD4AF37).withOpacity(0.3),
                  blurRadius: 20,
                ),
              ],
            ),
            child: const Icon(
              Icons.favorite_rounded,
              size: 40,
              color: Color(0xFFD4AF37),
            ),
          )
              .animate(
                onPlay: (controller) => controller.repeat(reverse: true),
              )
              .scale(
                begin: const Offset(0.92, 0.92),
                end: const Offset(1.12, 1.12),
                duration: 1400.ms,
              ),

          const SizedBox(height: 25),

          Text(
            "Thank You",
            style: GoogleFonts.greatVibes(
              fontSize: 58,
              color: const Color(0xFF1E3A8A),
              shadows: [
                Shadow(
                  color: const Color(0xFF3B82F6).withOpacity(0.25),
                  blurRadius: 15,
                ),
              ],
            ),
          ).animate().fade().moveY(begin: 25),

          const SizedBox(height: 18),

          Text(
            "For being an essential part of\nour story and love journey.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.8,
              color: const Color(0xFF334155),
            ),
          ).animate(delay: 300.ms).fade(),

          const SizedBox(height: 35),

          Container(
            width: 140,
            height: 1.5,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Color(0xFFD4AF37),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          const SizedBox(height: 25),

          Text(
            "WITH LOVE & GRATITUDE",
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 3,
              color: const Color(0xFF1E40AF),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "${WeddingData.brideName} & ${WeddingData.groomName}",
            style: GoogleFonts.greatVibes(
              fontSize: 38,
              color: const Color(0xFF1E3A8A),
            ),
          ),

          const SizedBox(height: 45),

          GestureDetector(
            onTap: onScrollToTop,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF0F172A).withOpacity(0.8),
                    border: Border.all(color: const Color(0xFFD4AF37)),
                  ),
                  child: const Icon(
                    Icons.keyboard_double_arrow_up_rounded,
                    size: 26,
                    color: Color(0xFFD4AF37),
                  ),
                )
                    .animate(
                      onPlay: (controller) => controller.repeat(),
                    )
                    .moveY(
                      begin: 0,
                      end: -8,
                      duration: 900.ms,
                    ),

                const SizedBox(height: 10),

                Text(
                  "Back to Top",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF334155),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
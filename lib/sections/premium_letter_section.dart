// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';
import '../widgets/glass_card.dart';

class PremiumLetter extends StatelessWidget {
  const PremiumLetter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 50,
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
                  color: const Color(0xFF3B82F6).withOpacity(0.3),
                  blurRadius: 20,
                ),
              ],
            ),
            child: const Icon(
              Icons.mark_email_read_rounded,
              size: 40,
              color: Color(0xFFD4AF37),
            ),
          ).animate().scale(duration: 900.ms),

          const SizedBox(height: 20),

          Text(
            "A Letter To Our Guests",
            style: GoogleFonts.greatVibes(
              fontSize: 46,
              color: const Color(0xFFF8FAFC),
              shadows: [
                Shadow(
                  color: const Color(0xFF3B82F6).withOpacity(0.5),
                  blurRadius: 15,
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          GlassCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Text(
                  "Dear Family & Beloved Friends,",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFD4AF37),
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  "Your presence and blessings mean more to us than words can ever express. Thank you for walking alongside us as we celebrate our love and begin this beautiful new journey together.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    height: 1.8,
                    color: const Color(0xFFCBD5E1),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: 100,
                  height: 1,
                  color: const Color(0xFFD4AF37).withOpacity(0.4),
                ),

                const SizedBox(height: 20),

                Text(
                  "With All Our Love",
                  style: GoogleFonts.greatVibes(
                    fontSize: 32,
                    color: const Color(0xFFD4AF37),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "${WeddingData.brideName} & ${WeddingData.groomName}",
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFF8FAFC),
                  ),
                ),
              ],
            ),
          ).animate(delay: 300.ms).fade().moveY(begin: 30),
        ],
      ),
    );
  }
}
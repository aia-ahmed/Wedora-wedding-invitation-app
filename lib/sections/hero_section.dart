// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';
import '../widgets/countdown_widget.dart';
import '../widgets/safe_asset_image.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Top Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A).withOpacity(0.4),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: const Color(0xFFD4AF37).withOpacity(0.5),
                  width: 1,
                ),
              ),
              child: Text(
                "TOGETHER WITH THEIR FAMILIES",
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.5,
                  color: const Color(0xFFCBD5E1),
                ),
              ),
            ).animate().fade(duration: 600.ms).slideY(begin: -0.3),

            const SizedBox(height: 20),

            Text(
              "Invite You To Celebrate The Wedding Of",
              style: GoogleFonts.greatVibes(
                fontSize: 48,
                color: const Color(0xFFD4AF37),
              ),
            ).animate().fade(delay: 200.ms),

            const SizedBox(height: 30),

            // Couple Photos Row with Gold Borders
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildAvatar(WeddingData.brideImage, WeddingData.brideName),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF0F172A),
                      border: Border.all(
                        color: const Color(0xFFD4AF37),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3B82F6).withOpacity(0.3),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.favorite_rounded,
                      color: Color(0xFFD4AF37),
                      size: 24,
                    ),
                  ),
                ),

                _buildAvatar(WeddingData.groomImage, WeddingData.groomName),
              ],
            ).animate().fade(delay: 400.ms).scale(),

            const SizedBox(height: 30),

            // Couple Names Header
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: WeddingData.brideName,
                    style: GoogleFonts.greatVibes(
                      fontSize: 54,
                      color: const Color(0xFF1E3A8A),
                      shadows: [
                        Shadow(
                          color: const Color(0xFF3B82F6).withOpacity(0.3),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  ),
                  TextSpan(
                    text: "  &  ",
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 32,
                      fontStyle: FontStyle.italic,
                      color: const Color(0xFFD4AF37),
                    ),
                  ),
                  TextSpan(
                    text: WeddingData.groomName,
                    style: GoogleFonts.greatVibes(
                      fontSize: 54,
                      color: const Color(0xFF1E3A8A),
                      shadows: [
                        Shadow(
                          color: const Color(0xFF3B82F6).withOpacity(0.3),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ).animate().fade(delay: 600.ms).slideY(begin: 0.2),

            const SizedBox(height: 18),

            // Date & Time Banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A).withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFD4AF37).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    color: Color(0xFFD4AF37),
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "${WeddingData.weddingDate}  •  ${WeddingData.weddingTime}",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2,
                      color: const Color(0xFFE2E8F0),
                    ),
                  ),
                ],
              ),
            ).animate(delay: 800.ms).fade(),

            const SizedBox(height: 35),

            // Embedded Live Real-Time Countdown Timer
            CountdownWidget(
              targetDate: WeddingData.weddingDateTime,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(String imagePath, String label) {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFD4AF37),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3B82F6).withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipOval(
            child: SafeAssetImage(
              imagePath: imagePath,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFFD4AF37),
          ),
        ),
      ],
    );
  }
}
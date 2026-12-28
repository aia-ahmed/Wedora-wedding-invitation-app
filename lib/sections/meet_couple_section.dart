import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';
import '../widgets/glass_card.dart';
import '../widgets/section_title.dart';
import '../widgets/safe_asset_image.dart';

class MeetTheCoupleSection extends StatelessWidget {
  const MeetTheCoupleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 50),
      child: Column(
        children: [
          const SectionTitle(
            title: "Meet The Couple",
            subtitle: "Two souls destined to become one.",
          ),

          const SizedBox(height: 40),

          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _personCard(
                    image: WeddingData.brideImage,
                    title: "The Bride",
                    name: WeddingData.brideName,
                    description: "Loves books, coffee and beautiful sunsets.",
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: _personCard(
                    image: WeddingData.groomImage,
                    title: "The Groom",
                    name: WeddingData.groomName,
                    description: "Passionate about photography and travel.",
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          // Couple Portrait Card
          GlassCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SafeAssetImage(
                    imagePath: WeddingData.coupleImage,
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "\"Two lives, two hearts, joined in love forever.\"",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    color: const Color(0xFFD4AF37),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ).animate().fade().moveY(begin: 30),
        ],
      ),
    );
  }

  Widget _personCard({
    required String image,
    required String title,
    required String name,
    required String description,
  }) {
    return GlassCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFD4AF37),
                width: 2,
              ),
            ),
            child: ClipOval(
              child: SafeAssetImage(
                imagePath: image,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
              color: const Color(0xFF94A3B8),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            name,
            style: GoogleFonts.greatVibes(
              fontSize: 34,
              color: const Color(0xFFF8FAFC),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 12,
              height: 1.6,
              color: const Color(0xFFCBD5E1),
            ),
          ),
        ],
      ),
    ).animate().fade().moveY(begin: 25);
  }
}

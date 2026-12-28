// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';
import '../widgets/glass_card.dart';
import '../widgets/section_title.dart';
import '../widgets/safe_asset_image.dart';

class WeddingDetailsSection extends StatelessWidget {
  const WeddingDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 50),
      child: Column(
        children: [
          const SectionTitle(
            title: "Wedding Details",
            subtitle: "Everything you need for our special day.",
          ),

          const SizedBox(height: 35),

          GlassCard(
            child: Column(
              children: [
                _item(Icons.calendar_month_rounded, WeddingData.weddingDate, "Date"),

                _divider(),

                _item(Icons.schedule_rounded, WeddingData.weddingTime, "Time"),

                _divider(),

                _item(Icons.location_on_outlined, WeddingData.venue, "Venue"),

                const SizedBox(height: 6),

                Text(
                  WeddingData.city,
                  style: GoogleFonts.poppins(color: const Color(0xFFCBD5E1), fontSize: 13),
                ),

                const SizedBox(height: 20),

                // Map Image Container
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SafeAssetImage(
                        imagePath: WeddingData.mapImage,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        height: 180,
                        width: double.infinity,
                        color: Colors.black.withOpacity(0.3),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A).withOpacity(0.85),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: const Color(0xFFD4AF37)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.map_rounded, color: Color(0xFFD4AF37), size: 18),
                            const SizedBox(width: 8),
                            Text(
                              "Open Venue Map",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFFF8FAFC),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                _divider(),

                _item(Icons.checkroom_outlined, "Dress Code", "Theme"),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E3A8A).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: const Color(0xFFD4AF37).withOpacity(0.4),
                    ),
                  ),
                  child: Text(
                    "✨ Royal Blue & Formal Elegance",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFFF8FAFC),
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ).animate().fade().moveY(begin: 30),
        ],
      ),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Divider(color: const Color(0xFFD4AF37).withOpacity(0.25)),
    );
  }

  Widget _item(IconData icon, String text, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF1E3A8A).withOpacity(0.5),
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.4)),
          ),
          child: Icon(icon, color: const Color(0xFFD4AF37), size: 24),
        ),
        const SizedBox(height: 10),
        Text(
          label.toUpperCase(),
          style: GoogleFonts.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            letterSpacing: 2,
            color: const Color(0xFF94A3B8),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: const Color(0xFFF8FAFC),
          ),
        ),
      ],
    );
  }
}

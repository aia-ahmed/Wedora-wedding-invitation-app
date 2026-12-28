// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/section_title.dart';

class TimelineSection extends StatelessWidget {
  const TimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 28,
        vertical: 50,
      ),
      child: Column(
        children: [
          const SectionTitle(
            title: "Our Love Story",
            subtitle: "Every chapter led us to this magical moment.",
            titleFontSize: 40,
            subtitleFontSize: 12,
            titleColor: Color(0xFF1E3A8A),
            subtitleColor: Color(0xFF1E40AF),
          ),

          const SizedBox(height: 45),

          const TimelineTile(
            year: "2018",
            title: "First Encounter",
            description: "A chance meeting that sparked a lifelong connection.",
            icon: Icons.favorite_border_rounded,
          ),

          const TimelineTile(
            year: "2020",
            title: "Best Friends & Partners",
            description: "Growing together through endless laughter and shared dreams.",
            icon: Icons.people_alt_outlined,
          ),

          const TimelineTile(
            year: "2023",
            title: "The Proposal",
            description: "Under the stars, a simple 'Yes' changed everything.",
            icon: Icons.diamond_outlined,
          ),

          const TimelineTile(
            year: "2026",
            title: "Wedding Celebration",
            description: "Beginning forever surrounded by the ones we cherish.",
            icon: Icons.favorite_rounded,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class TimelineTile extends StatelessWidget {
  final String year;
  final String title;
  final String description;
  final IconData icon;
  final bool isLast;

  const TimelineTile({
    super.key,
    required this.year,
    required this.title,
    required this.description,
    required this.icon,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1E3A8A),
                border: Border.all(
                  color: const Color(0xFFD4AF37),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withOpacity(0.4),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Icon(
                icon,
                color: const Color(0xFFD4AF37),
                size: 20,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 90,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFD4AF37),
                      Color(0xFF1E3A8A),
                    ],
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(width: 20),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  year,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E40AF),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E3A8A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    height: 1.5,
                    color: const Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ],
    ).animate().fade().moveX(begin: 30);
  }
}
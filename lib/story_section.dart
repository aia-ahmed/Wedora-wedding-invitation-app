import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  Widget buildCard({
    required String year,
    required String title,
    required String subtitle,
    required int delay,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [

          //--------------------------------

          Container(
            width: 65,
            height: 65,
            decoration: const BoxDecoration(
              color: Color(0xffF8E7EE),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                year,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff8B5C72),
                ),
              ),
            ),
          ),

          const SizedBox(width: 20),

          //--------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff5C4348),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    height: 1.6,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: delay))
        .fade()
        .moveX(begin: 40);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffFFF4F6),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 60,
      ),
      child: Column(
        children: [

          Text(
            "Our Story",
            style: GoogleFonts.greatVibes(
              fontSize: 48,
              color: const Color(0xff8B5C72),
            ),
          )
              .animate()
              .fade()
              .moveY(begin: 20),

          const SizedBox(height: 45),

          buildCard(
            year: "2019",
            title: "We Met",
            subtitle:
                "Two strangers crossed paths and a beautiful story quietly began.",
            delay: 300,
          ),

          buildCard(
            year: "2021",
            title: "First Date",
            subtitle:
                "Coffee, endless conversations, and countless unforgettable smiles.",
            delay: 600,
          ),

          buildCard(
            year: "2024",
            title: "She Said Yes",
            subtitle:
                "One question, one ring, and a lifetime of promises ahead.",
            delay: 900,
          ),

          buildCard(
            year: "2026",
            title: "Forever Begins",
            subtitle:
                "Now we can't wait to celebrate this special day with you.",
            delay: 1200,
          ),
        ],
      ),
    );
  }
}
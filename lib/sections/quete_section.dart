import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wedding_app/widgets/floral_backgroun.dart';
import 'package:wedding_app/models/wedding_data.dart';
import '../widgets/glass_card.dart';


class QuoteSection extends StatelessWidget {
  const QuoteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return FloralBackground(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 28,
          vertical: 70,
        ),
        child: Center(
          child: GlassCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.format_quote_rounded,
                  size: 50,
                  color: Color(0xffD46A92),
                ),

                const SizedBox(height: 25),

                Text(
                  WeddingData.quote,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 34,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff6B495A),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: 70,
                  height: 2,
                  decoration: BoxDecoration(
                    color: const Color(0xffE7B7C8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  "A Promise Forever",
                  style: GoogleFonts.poppins(
                    letterSpacing: 2,
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          )
              .animate()
              .fade(duration: 700.ms)
              .moveY(begin: 35)
              .scale(begin: const Offset(.95, .95)),
        ),
      ),
    );
  }
}
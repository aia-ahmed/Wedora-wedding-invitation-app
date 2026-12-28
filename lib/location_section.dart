import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class LocationSection extends StatelessWidget {
  const LocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffFFF8F8),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 60,
      ),
      child: Column(
        children: [

          Text(
            "Wedding Venue",
            style: GoogleFonts.greatVibes(
              fontSize: 48,
              color: const Color(0xff8B5C72),
            ),
          ),

          const SizedBox(height: 40),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 18,
                  color: Colors.black12,
                  offset: Offset(0,10),
                )
              ],
            ),
            child: Column(
              children: [

                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(26),
                  ),
                  child: Image.network(
                    "https://staticmapmaker.com/img/google-placeholder.png",
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [

                      Icon(
                        Icons.location_on,
                        color: Color(0xffE56B8A),
                        size: 36,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Royal Palace",
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff5C4348),
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        "Mansoura, Egypt",
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          letterSpacing: 1,
                        ),
                      ),

                      SizedBox(height: 20),

                      Container(
                        width: 70,
                        height: 2,
                        color: Color(0xffE6B8C9),
                      ),

                      SizedBox(height: 20),

                      Text(
                        "We can't wait to celebrate\nthis special day with you.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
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
              .animate()
              .fade(duration: 700.ms)
              .moveY(begin: 40),
        ],
      ),
    );
  }
}
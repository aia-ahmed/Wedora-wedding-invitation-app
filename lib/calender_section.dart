import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class CalendarSection extends StatelessWidget {
  const CalendarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffFFF3F6),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 70,
      ),
      child: Column(
        children: [

          Text(
            "Save The Date",
            style: GoogleFonts.greatVibes(
              fontSize: 48,
              color: const Color(0xff8B5C72),
            ),
          )
              .animate()
              .fade()
              .moveY(begin: 20),

          const SizedBox(height: 40),

          Container(
            width: 300,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 30,
            ),

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius: BorderRadius.circular(28),

              boxShadow: const [

                BoxShadow(

                  color: Colors.black12,

                  blurRadius: 20,

                  offset: Offset(0,12),

                )

              ],

            ),

            child: Column(

              children: [

                Text(
                  "SATURDAY",
                  style: GoogleFonts.poppins(
                    letterSpacing: 3,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  width: 70,
                  height: 2,
                  color: const Color(0xffE4B4C7),
                ),

                const SizedBox(height: 22),

                Text(
                  "25",
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff8B5C72),
                  ),
                ),

                Text(
                  "September",
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 34,
                    color: const Color(0xff5E444B),
                  ),
                ),

                Text(
                  "2026",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    letterSpacing: 2,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 24),

                Container(
                  width: 70,
                  height: 2,
                  color: const Color(0xffE4B4C7),
                ),

                const SizedBox(height: 24),

                const Icon(
                  Icons.favorite,
                  color: Color(0xffE56B8A),
                  size: 26,
                ),

                const SizedBox(height: 18),

                Text(
                  "4:00 PM",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: const Color(0xff5E444B),
                  ),
                ),
              ],
            ),
          )
              .animate(delay: 300.ms)
              .fade()
              .scale(begin: const Offset(.95, .95)),
        ],
      ),
    );
  }
}
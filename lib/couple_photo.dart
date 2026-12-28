import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class CouplePhotoSection extends StatelessWidget {
  const CouplePhotoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffFFF8F8),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 50,
      ),

      child: Column(
        children: [

          //----------------------------------
          // Title
          //----------------------------------

          Text(
            "Our Beginning",
            style: GoogleFonts.cormorantGaramond(
              fontSize: 34,
              fontWeight: FontWeight.w600,
              color: const Color(0xff6A4E4E),
            ),
          )
              .animate()
              .fade()
              .moveY(begin: 20),

          const SizedBox(height: 35),

          //----------------------------------
          // Polaroid
          //----------------------------------

          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius: BorderRadius.circular(24),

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

                ClipRRect(

                  borderRadius: BorderRadius.circular(18),

                  child: Image.network(

                    "https://i.pinimg.com/736x/8c/b7/49/8cb7499a00b357ea49136a5240431ec3.jpg",

                    height: 380,

                    width: double.infinity,

                    fit: BoxFit.cover,

                  ),

                ),

                const SizedBox(height:20),

                Text(

                  "Forever Begins Here",

                  style: GoogleFonts.greatVibes(

                    fontSize:36,

                    color: const Color(0xff8B5C72),

                  ),

                ),

                const SizedBox(height:8),

                Text(

                  "25 September 2026",

                  style: GoogleFonts.poppins(

                    fontSize:13,

                    letterSpacing:2,

                    color: Colors.grey,

                  ),

                ),

              ],

            ),

          )
              .animate(delay: 300.ms)
              .fade(duration: 700.ms)
              .scale(begin: const Offset(.95, .95)),
        ],
      ),
    );
  }
}
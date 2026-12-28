import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class ChildhoodSection extends StatelessWidget {
  const ChildhoodSection({super.key});

  Widget photoCard(String image, String title, int delay) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 18,
              offset: Offset(0, 8),
            )
          ],
        ),
        child: Column(
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                image,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              title,
              style: GoogleFonts.greatVibes(
                fontSize: 30,
                color: const Color(0xff8B5C72),
              ),
            ),
          ],
        ),
      )
          .animate(delay: Duration(milliseconds: delay))
          .fade()
          .moveY(begin: 30),
    );
  }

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
            "From Little Dreams",
            style: GoogleFonts.greatVibes(
              fontSize: 48,
              color: const Color(0xff8B5C72),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "To A Beautiful Forever",
            style: GoogleFonts.poppins(
              color: Colors.grey,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 40),

          Row(
            children: [

              photoCard(
                "https://i.pinimg.com/736x/b4/1a/a0/b41aa09fffc4ba71e9ce9b19a54c879d.jpg",
                "Little Aya",
                300,
              ),

              const SizedBox(width: 18),

              photoCard(
                "https://i.pinimg.com/736x/8c/b7/49/8cb7499a00b357ea49136a5240431ec3.jpg",
                "Little Ahmed",
                600,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
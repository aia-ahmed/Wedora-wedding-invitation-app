import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';
import '../widgets/floral_backgroun.dart';
import 'wedding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 3),
      () {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 2000),
            pageBuilder: (_, animation, _) => FadeTransition(
              opacity: animation,
              child: const WeddingScreen(),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FloralBackground(
        child: SafeArea(
          child: Stack(
            children: [
              // Ambient glow effect
              Center(
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF3B82F6).withValues(alpha: 0.08),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                        blurRadius: 70,
                        spreadRadius: 20,
                      ),
                    ],
                  ),
                ),
              ),

              // Scrollable layout to prevent bottom overflow on any device
              Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Glowing Rings / Heart Icon
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF1E3A8A).withValues(alpha: 0.15),
                          border: Border.all(
                            color: const Color(0xFFD4AF37).withValues(alpha: 0.6),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFD4AF37).withValues(alpha: 0.2),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.favorite_rounded,
                          color: Color(0xFFD4AF37),
                          size: 40,
                        ),
                      )
                          .animate(onPlay: (c) => c.repeat(reverse: true))
                          .scale(
                            begin: const Offset(0.92, 0.92),
                            end: const Offset(1.1, 1.1),
                            duration: 1600.ms,
                          ),

                      const SizedBox(height: 25),

                      Text(
                        "WEDDING INVITATION",
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 4,
                          color: const Color(0xFF64748B),
                        ),
                      ).animate().fade().moveY(begin: -15),

                      const SizedBox(height: 14),

                      Text(
                        WeddingData.brideName,
                        style: GoogleFonts.greatVibes(
                          fontSize: 54,
                          color: const Color(0xFF1E3A8A),
                          shadows: const [
                            Shadow(
                              color: Color(0x403B82F6),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                      ).animate().fade().moveY(begin: 20),

                      Text(
                        "&",
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 30,
                          fontStyle: FontStyle.italic,
                          color: const Color(0xFFD4AF37),
                        ),
                      ).animate(delay: 200.ms).fade(),

                      Text(
                        WeddingData.groomName,
                        style: GoogleFonts.greatVibes(
                          fontSize: 54,
                          color: const Color(0xFF1E3A8A),
                          shadows: const [
                            Shadow(
                              color: Color(0x403B82F6),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                      ).animate(delay: 400.ms).fade().moveY(begin: 20),

                      const SizedBox(height: 30),

                      Container(
                        width: 130,
                        height: 1.5,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Color(0xFFD4AF37),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        "Every Love Story\nIs Beautiful",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          letterSpacing: 2,
                          color: const Color(0xFF475569),
                          height: 1.7,
                        ),
                      ).animate(delay: 600.ms).fade(),

                      const SizedBox(height: 40),

                      const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(0xFFD4AF37),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
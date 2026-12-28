import 'package:flutter/material.dart';
import '../widgets/floral_backgroun.dart';
import '../sections/hero_section.dart';
import '../sections/meet_couple_section.dart';
import '../sections/timeline_section.dart';
import '../sections/wedding_details_section.dart';
import '../sections/gellery_section.dart';
import '../sections/premium_letter_section.dart';
import '../sections/rsvp_section.dart';
import '../sections/thanks_section.dart';

class WeddingScreen extends StatefulWidget {
  const WeddingScreen({super.key});

  @override
  State<WeddingScreen> createState() => _WeddingScreenState();
}

class _WeddingScreenState extends State<WeddingScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FloralBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // Hero Section with Live Countdown Timer
                const HeroSection(),

                const SizedBox(height: 20),

                // Couple Introduction
                const MeetTheCoupleSection(),

                const SizedBox(height: 20),

                // Wedding Timeline
                const TimelineSection(),

                const SizedBox(height: 20),

                // Date + Venue + Map
                const WeddingDetailsSection(),

                const SizedBox(height: 20),

                // Gallery Photos with Lightbox Modal
                const GallerySection(),

                const SizedBox(height: 20),

                // Romantic Message Letter
                const PremiumLetter(),

                const SizedBox(height: 20),

                // Guest RSVP Form Section
                RSVPSection(),

                const SizedBox(height: 20),

                // Ending & Scroll to top
                ThankYouSection(
                  onScrollToTop: _scrollToTop,
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
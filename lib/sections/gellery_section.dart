// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/section_title.dart';
import '../widgets/safe_asset_image.dart';

class GallerySection extends StatelessWidget {
  const GallerySection({super.key});

  static const List<String> galleryImages = [
    "assets/images/gallery 1.jpg",
    "assets/images/gallery 2.jpg",
    "assets/images/gallery 3.jpg",
    "assets/images/gallery 4.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
      child: Column(
        children: [
          const SectionTitle(
            title: "Captured Moments",
            subtitle: "Some moments last forever in our hearts.",
          ),

          const SizedBox(height: 40),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildPhotoTile(context, galleryImages[0], 220),
                    const SizedBox(height: 15),
                    _buildPhotoTile(context, galleryImages[1], 170),
                  ],
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  children: [
                    _buildPhotoTile(context, galleryImages[2], 170),
                    const SizedBox(height: 15),
                    _buildPhotoTile(context, galleryImages[3], 220),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoTile(
    BuildContext context,
    String imagePath,
    double height,
  ) {
    return GestureDetector(
      onTap: () => _openLightbox(context, imagePath),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: const Color(0xFFD4AF37).withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1E3A8A).withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: height,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Text(
                        error.toString(),
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  },
                ),
                Container(color: Colors.black.withOpacity(0.1)),
                const Positioned(
                  right: 10,
                  bottom: 10,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.black45,
                    child: Icon(
                      Icons.fullscreen_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ).animate().fade().moveY(begin: 30),
    );
  }

  void _openLightbox(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      barrierColor: Colors.black,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD4AF37), width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SafeAssetImage(
                  imagePath: imagePath,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Laila & Ali",
              style: GoogleFonts.greatVibes(
                fontSize: 28,
                color: const Color(0xFFD4AF37),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

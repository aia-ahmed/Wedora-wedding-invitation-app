// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/wedding_data.dart';
import '../widgets/glass_card.dart';
import '../widgets/section_title.dart';

class RSVPSection extends StatefulWidget {
  const RSVPSection({super.key});

  @override
  State<RSVPSection> createState() => _RSVPSectionState();
}

class _RSVPSectionState extends State<RSVPSection> {
  final _nameController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isAttending = true;
  int _guestCount = 1;
  bool _submitted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitRSVP() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please enter your name to confirm RSVP.",
            style: GoogleFonts.poppins(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1E3A8A),
        ),
      );
      return;
    }

    setState(() {
      _submitted = true;
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFD4AF37), width: 1.5),
        ),
        title: Column(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Color(0xFFD4AF37),
              size: 55,
            ),
            const SizedBox(height: 12),
            Text(
              "RSVP Confirmed!",
              style: GoogleFonts.greatVibes(
                fontSize: 36,
                color: const Color(0xFFF8FAFC),
              ),
            ),
          ],
        ),
        content: Text(
          "Thank you ${_nameController.text.trim()}! We look forward to celebrating our wedding day with you.",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: const Color(0xFFCBD5E1),
            height: 1.6,
          ),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E3A8A),
                foregroundColor: const Color(0xFFD4AF37),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: const BorderSide(color: Color(0xFFD4AF37)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              child: Text(
                "Done",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 50,
      ),
      child: Column(
        children: [
          const SectionTitle(
            title: "RSVP",
            subtitle: "We would be honored by your presence.",
          ),

          const SizedBox(height: 35),

          // Interactive RSVP Form Card
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Confirm Your Attendance",
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFD4AF37),
                  ),
                ),
                const SizedBox(height: 18),

                // Guest Name Input
                _buildTextField(
                  controller: _nameController,
                  label: "Full Name",
                  hint: "Enter your full name",
                  icon: Icons.person_outline_rounded,
                ),

                const SizedBox(height: 16),

                // Attendance Selector
                Text(
                  "Will You Attend?",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFCBD5E1),
                  ),
                ),
                const SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isAttending = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _isAttending
                                ? const Color(0xFF1E3A8A)
                                : const Color(0xFF0F172A).withOpacity(0.5),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: _isAttending
                                  ? const Color(0xFFD4AF37)
                                  : const Color(0xFF94A3B8).withOpacity(0.3),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Joyfully Accept",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _isAttending
                                    ? const Color(0xFFD4AF37)
                                    : const Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isAttending = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !_isAttending
                                ? const Color(0xFF1E3A8A)
                                : const Color(0xFF0F172A).withOpacity(0.5),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: !_isAttending
                                  ? const Color(0xFFD4AF37)
                                  : const Color(0xFF94A3B8).withOpacity(0.3),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Regretfully Decline",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: !_isAttending
                                    ? const Color(0xFFD4AF37)
                                    : const Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Number of Guests Dropdown
                if (_isAttending) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Number of Guests",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFCBD5E1),
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _guestCount > 1
                                ? () => setState(() => _guestCount--)
                                : null,
                            icon: const Icon(Icons.remove_circle_outline_rounded,
                                color: Color(0xFFD4AF37)),
                          ),
                          Text(
                            "$_guestCount",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFF8FAFC),
                            ),
                          ),
                          IconButton(
                            onPressed: () => setState(() => _guestCount++),
                            icon: const Icon(Icons.add_circle_outline_rounded,
                                color: Color(0xFFD4AF37)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                // Warm Wishes Message Input
                _buildTextField(
                  controller: _messageController,
                  label: "Message for the Couple",
                  hint: "Write your heartfelt wishes...",
                  icon: Icons.chat_bubble_outline_rounded,
                  maxLines: 2,
                ),

                const SizedBox(height: 24),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitRSVP,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD4AF37),
                      foregroundColor: const Color(0xFF0F172A),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 6,
                    ),
                    child: Text(
                      _submitted ? "Update RSVP" : "Confirm RSVP",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ).animate().fade().moveY(begin: 30),

          const SizedBox(height: 35),

          // Contact Information Cards
          Row(
            children: [
              Expanded(
                child: _contactTile(
                  icon: Icons.phone_android_rounded,
                  title: "Bride Contact",
                  name: WeddingData.brideName,
                  value: "+20 100 000 0000",
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _contactTile(
                  icon: Icons.phone_android_rounded,
                  title: "Groom Contact",
                  name: WeddingData.groomName,
                  value: "+20 111 000 0000",
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // QR Code Card for Navigation
          GlassCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.network(
                    "https://api.qrserver.com/v1/create-qr-code/?size=180x180&data=https://maps.google.com",
                    width: 120,
                    height: 120,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.qr_code_2_rounded,
                      size: 100,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "Scan QR Code for Location",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFFCBD5E1),
                  ),
                ),
              ],
            ),
          ).animate(delay: 400.ms).fade().scale(begin: const Offset(0.9, 0.9)),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFFCBD5E1),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: GoogleFonts.poppins(color: const Color(0xFFF8FAFC), fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(color: const Color(0xFF64748B), fontSize: 12),
            prefixIcon: Icon(icon, color: const Color(0xFFD4AF37), size: 20),
            filled: true,
            fillColor: const Color(0xFF0F172A).withOpacity(0.6),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: const Color(0xFFD4AF37).withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: const Color(0xFF94A3B8).withOpacity(0.2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFD4AF37)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _contactTile({
    required IconData icon,
    required String title,
    required String name,
    required String value,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1E3A8A).withOpacity(0.5),
              border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.4)),
            ),
            child: Icon(icon, color: const Color(0xFFD4AF37), size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: GoogleFonts.greatVibes(
              fontSize: 24,
              color: const Color(0xFFF8FAFC),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: const Color(0xFFCBD5E1),
            ),
          ),
        ],
      ),
    );
  }
}
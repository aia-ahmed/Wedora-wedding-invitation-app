import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedDivider extends StatelessWidget {
  const AnimatedDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 45,
      ),
      child: Row(
        children: [

          Expanded(
            child: Container(
              height: 1,
              color: Colors.pink.shade100,
            ),
          ),

          const SizedBox(width: 18),

          Icon(
            Icons.favorite,
            color: Colors.pink.shade300,
            size: 18,
          )
              .animate(
                onPlay: (controller) => controller.repeat(),
              )
              .scale(
                begin: const Offset(.9, .9),
                end: const Offset(1.1, 1.1),
                duration: 1400.ms,
              ),

          const SizedBox(width: 18),

          Expanded(
            child: Container(
              height: 1,
              color: Colors.pink.shade100,
            ),
          ),
        ],
      ),
    ).animate().fade().moveY(begin: 20);
  }
}
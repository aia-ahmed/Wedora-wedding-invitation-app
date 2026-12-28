import 'package:flutter/material.dart';

class ScrollProgress extends StatelessWidget {
  final double progress;

  const ScrollProgress({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        height: 4,
        width: MediaQuery.of(context).size.width * progress,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xffEFA8C8),
              Color(0xffD46A92),
            ],
          ),
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}
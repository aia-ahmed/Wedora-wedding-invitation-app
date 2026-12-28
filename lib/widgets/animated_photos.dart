import 'package:flutter/material.dart';

class AnimatedPhoto extends StatefulWidget {
  final String image;

  const AnimatedPhoto({
    super.key,
    required this.image,
  });

  @override
  State<AnimatedPhoto> createState() => _AnimatedPhotoState();
}

class _AnimatedPhotoState extends State<AnimatedPhoto> {

  bool zoom = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        setState(() {
          zoom = true;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),

      child: AnimatedScale(
        scale: zoom ? 1.06 : 1,
        duration: const Duration(seconds: 10),
        curve: Curves.easeOut,
        child: Image.network(
          widget.image,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
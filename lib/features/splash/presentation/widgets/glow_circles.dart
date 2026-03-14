import 'package:flutter/material.dart';

class SplashBackgroundGlow extends StatelessWidget {
  final double size;
  final Color color;
  final double blur;

  const SplashBackgroundGlow({
    super.key,
    required this.size,
    required this.color,
    required this.blur,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: blur,
            spreadRadius: blur / 2,
          ),
        ],
      ),
    );
  }
}

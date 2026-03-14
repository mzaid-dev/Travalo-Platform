import 'dart:ui';
import 'package:flutter/material.dart';

class GlowCircle extends StatelessWidget {
  final double size;
  final Color color;
  final double blur;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;

  const GlowCircle({
    required this.size,
    required this.color,
    required this.blur,
    this.left,
    this.top,
    this.right,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(
        sigmaX: blur,
        sigmaY: blur,
        tileMode: TileMode.decal,
      ),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
    }
}
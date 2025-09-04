import 'package:flutter/material.dart';

class GifIcon extends StatelessWidget {
  final String gifPath;
  final double size;
  final Color? color;

  const GifIcon({
    super.key,
    required this.gifPath,
    this.size = 24.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      child: Image.asset(
        gifPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        color: color, // Pour appliquer une couleur si nécessaire
      ),
    );
  }
}

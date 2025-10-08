import 'dart:math';
import 'package:flutter/material.dart';

class NightSkyPainter extends CustomPainter {
  final rnd = Random();

  @override
  void paint(Canvas canvas, Size size) {
    final sky = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.black, Color(0xFF1C1C3A)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, sky);

    final moonPaint = Paint()..color = Colors.yellowAccent;
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 40, moonPaint);

    final star = Paint()..color = Colors.white;
    for (int i = 0; i < 80; i++) {
      final dx = rnd.nextDouble() * size.width;
      final dy = rnd.nextDouble() * size.height * 0.6;
      canvas.drawCircle(Offset(dx, dy), 1.5, star);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
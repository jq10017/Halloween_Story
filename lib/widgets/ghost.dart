import 'package:flutter/material.dart';

class Ghost extends StatelessWidget {
  final double size;
  const Ghost({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 1.1),
      painter: _GhostPainter(),
    );
  }
}

class _GhostPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final body = Path()
      ..moveTo(size.width * .2, size.height * .2)
      ..quadraticBezierTo(size.width * .5, 0, size.width * .8, size.height * .2)
      ..lineTo(size.width * .8, size.height * .9)
      ..quadraticBezierTo(size.width * .7, size.height, size.width * .6, size.height * .9)
      ..quadraticBezierTo(size.width * .5, size.height, size.width * .4, size.height * .9)
      ..quadraticBezierTo(size.width * .3, size.height, size.width * .2, size.height * .9)
      ..close();

    final paint = Paint()..color = Colors.white.withOpacity(0.9);
    canvas.drawPath(body, paint);

    final eyePaint = Paint()..color = Colors.black;
    canvas.drawCircle(Offset(size.width * .35, size.height * .4), 6, eyePaint);
    canvas.drawCircle(Offset(size.width * .65, size.height * .4), 6, eyePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
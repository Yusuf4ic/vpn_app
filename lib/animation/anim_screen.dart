import 'package:flutter/material.dart';
import 'dart:math';

import 'package:vpn_app_ui/styles/style.dart';

class AnimatedTopArc extends StatefulWidget {
  const AnimatedTopArc({super.key});

  @override
  State<AnimatedTopArc> createState() => _AnimatedTopArcState();
}

class _AnimatedTopArcState extends State<AnimatedTopArc>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return CustomPaint(
            painter: _ArcPainter(progress: _controller.value),
          );
        },
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double progress;

  _ArcPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Style.primaryColor
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.square;

    const int totalDots = 70;
    final int visibleDots = (totalDots * progress).floor();

    final double radius = size.width / 1.3;
    final Offset center = Offset(size.width / 2, size.height);

    for (int i = 0; i < visibleDots; i++) {
      final double angle = pi + (i / totalDots) * pi;

      final Offset start = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );

      final Offset end = Offset(
        center.dx + (radius - 5) * cos(angle),
        center.dy + (radius - 5) * sin(angle),
      );

      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ArcPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

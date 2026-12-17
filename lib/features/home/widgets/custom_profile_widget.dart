import 'dart:math';

import 'package:flutter/material.dart';
class CustomClip extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.width / 2)
      ..arcTo(Rect.fromLTWH(0, 0, size.width, size.width), 0, pi, false)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}

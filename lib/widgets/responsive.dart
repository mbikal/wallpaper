import 'dart:math';

import 'package:flutter/material.dart';

class Responsive {
  static bool isCompact(BuildContext context) {
    return MediaQuery.of(context).size.width < 900;
  }

  static bool isTight(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  static double contentWidth(BuildContext context) {
    return min(MediaQuery.of(context).size.width - 32, 1100);
  }

  static EdgeInsets pagePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return const EdgeInsets.symmetric(horizontal: 20, vertical: 24);
    }
    if (width < 1000) {
      return const EdgeInsets.symmetric(horizontal: 40, vertical: 32);
    }
    return const EdgeInsets.symmetric(horizontal: 72, vertical: 40);
  }
}

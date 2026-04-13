import 'package:flutter/material.dart';

extension AppMediaQuery on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // Percentage-based width
  double wp(double percent) => screenWidth * percent;

  // Percentage-based height
  double hp(double percent) => screenHeight * percent;
}

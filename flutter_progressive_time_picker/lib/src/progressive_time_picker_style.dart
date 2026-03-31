import 'package:flutter/material.dart';

class ProgressiveTimePickerStyle {
  final Color backgroundColor;
  final Color activeColor;
  final Color inactiveColor;
  final Color textColor;
  final Color centerTextColor;
  final Color tickColor;
  final Color handleBorderColor;

  final double strokeWidth;
  final double handleRadius;
  final double tickLength;
  final double tickWidth;

  final TextStyle? timeTextStyle;
  final TextStyle? centerTextStyle;
  final TextStyle? handleLabelStyle;

  final Gradient? progressGradient;

  const ProgressiveTimePickerStyle({
    this.backgroundColor = const Color(0xFFF5F5F5),
    this.activeColor = Colors.teal,
    this.inactiveColor = const Color(0xFFE0E0E0),
    this.textColor = Colors.black,
    this.centerTextColor = Colors.black,
    this.tickColor = const Color(0xFFBDBDBD),
    this.handleBorderColor = Colors.white,
    this.strokeWidth = 14,
    this.handleRadius = 12,
    this.tickLength = 10,
    this.tickWidth = 2,
    this.timeTextStyle,
    this.centerTextStyle,
    this.handleLabelStyle,
    this.progressGradient,
  });
}

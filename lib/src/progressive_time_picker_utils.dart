import 'dart:math';
import 'package:flutter/material.dart';

class ProgressiveTimePickerUtils {
  static double timeToAngle(TimeOfDay time) {
    final totalMinutes = time.hour * 60 + time.minute;
    return (totalMinutes / 1440) * 2 * pi - pi / 2;
  }

  static TimeOfDay angleToTime(double angle) {
    double normalized = angle + pi / 2;

    while (normalized < 0) {
      normalized += 2 * pi;
    }

    while (normalized >= 2 * pi) {
      normalized -= 2 * pi;
    }

    final totalMinutes = ((normalized / (2 * pi)) * 1440).round();

    final hour = (totalMinutes ~/ 60) % 24;
    final minute = totalMinutes % 60;

    return TimeOfDay(hour: hour, minute: minute);
  }

  static Offset pointOnCircle(
      Offset center,
      double radius,
      double angle,
      ) {
    return Offset(
      center.dx + radius * cos(angle),
      center.dy + radius * sin(angle),
    );
  }
}
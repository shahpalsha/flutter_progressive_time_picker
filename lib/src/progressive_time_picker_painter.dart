import 'dart:math';
import 'package:flutter/material.dart';
import 'progressive_time_picker_style.dart';

class ProgressiveTimePickerPainter extends CustomPainter {
  final double startAngle;
  final double endAngle;
  final ProgressiveTimePickerStyle style;
  final bool showTicks;
  final bool enableGradient;
  final bool showHandleLabels;
  final Gradient? progressGradient;
  final String? startLabel;
  final String? endLabel;

  ProgressiveTimePickerPainter({
    required this.startAngle,
    required this.endAngle,
    required this.style,
    this.showTicks = true,
    this.enableGradient = false,
    this.showHandleLabels = false,
    this.progressGradient,
    this.startLabel,
    this.endLabel,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - style.strokeWidth - 10;

    final backgroundPaint = Paint()
      ..color = style.inactiveColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = style.strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    if (showTicks) {
      final tickPaint = Paint()
        ..color = style.textColor.withOpacity(0.35)
        ..strokeWidth = 2;

      for (int i = 0; i < 60; i++) {
        final angle = (2 * pi * i / 60) - pi / 2;

        final outer = Offset(
          center.dx + (radius + 12) * cos(angle),
          center.dy + (radius + 12) * sin(angle),
        );

        final inner = Offset(
          center.dx + (radius + (i % 5 == 0 ? 0 : 6)) * cos(angle),
          center.dy + (radius + (i % 5 == 0 ? 0 : 6)) * sin(angle),
        );

        canvas.drawLine(inner, outer, tickPaint);
      }
    }

    double sweepAngle = endAngle - startAngle;

    if (sweepAngle < 0) {
      sweepAngle += 2 * pi;
    }

    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = style.strokeWidth
      ..strokeCap = StrokeCap.round;

    if (enableGradient && progressGradient != null) {
      progressPaint.shader = progressGradient!.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );
    } else {
      progressPaint.color = style.activeColor;
    }

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );

    final startOffset = Offset(
      center.dx + radius * cos(startAngle),
      center.dy + radius * sin(startAngle),
    );

    final endOffset = Offset(
      center.dx + radius * cos(endAngle),
      center.dy + radius * sin(endAngle),
    );

    final handlePaint = Paint()
      ..color = style.activeColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(startOffset, style.handleRadius, handlePaint);
    canvas.drawCircle(endOffset, style.handleRadius, handlePaint);

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(startOffset, style.handleRadius, borderPaint);
    canvas.drawCircle(endOffset, style.handleRadius, borderPaint);

    if (showHandleLabels) {
      _drawLabel(canvas, startOffset, startLabel ?? 'Start');
      _drawLabel(canvas, endOffset, endLabel ?? 'End');
    }
  }

  void _drawLabel(Canvas canvas, Offset point, String text) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(point.dx, point.dy - 28),
        width: textPainter.width + 14,
        height: textPainter.height + 8,
      ),
      const Radius.circular(8),
    );

    final background = Paint()..color = Colors.white;

    canvas.drawRRect(rect, background);

    textPainter.paint(
      canvas,
      Offset(
        point.dx - textPainter.width / 2,
        point.dy - 34,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant ProgressiveTimePickerPainter oldDelegate) {
    return oldDelegate.startAngle != startAngle ||
        oldDelegate.endAngle != endAngle ||
        oldDelegate.style != style ||
        oldDelegate.showTicks != showTicks ||
        oldDelegate.enableGradient != enableGradient ||
        oldDelegate.showHandleLabels != showHandleLabels ||
        oldDelegate.startLabel != startLabel ||
        oldDelegate.endLabel != endLabel;
  }
}

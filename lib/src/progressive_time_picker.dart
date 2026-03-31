import 'dart:math';
import 'package:flutter/material.dart';
import 'progressive_time_picker_controller.dart';
import 'progressive_time_picker_painter.dart';
import 'progressive_time_picker_style.dart';
import 'progressive_time_picker_utils.dart';

class ProgressiveTimePicker extends StatefulWidget {
  final ProgressiveTimePickerController controller;
  final ProgressiveTimePickerStyle style;
  final double size;

  final bool is24HourMode;
  final bool showAmPmLabels;
  final bool showTicks;
  final bool enableGradient;
  final bool enableAnimation;
  final bool showHandleLabels;

  final TimeOfDay? minimumTime;
  final TimeOfDay? maximumTime;

  final List<TimeRange> disabledRanges;

  final ValueChanged<TimeOfDay>? onStartChanged;
  final ValueChanged<TimeOfDay>? onEndChanged;
  final VoidCallback? onDragStart;
  final VoidCallback? onDragEnd;

  const ProgressiveTimePicker({
    super.key,
    required this.controller,
    this.style = const ProgressiveTimePickerStyle(),
    this.size = 300,
    this.is24HourMode = true,
    this.showAmPmLabels = true,
    this.showTicks = true,
    this.enableGradient = false,
    this.enableAnimation = true,
    this.showHandleLabels = true,
    this.minimumTime,
    this.maximumTime,
    this.disabledRanges = const [],
    this.onStartChanged,
    this.onEndChanged,
    this.onDragStart,
    this.onDragEnd,
  });

  @override
  State<ProgressiveTimePicker> createState() =>
      _ProgressiveTimePickerState();
}

class _ProgressiveTimePickerState extends State<ProgressiveTimePicker>
    with SingleTickerProviderStateMixin {
  bool isDraggingStart = false;
  bool isDraggingEnd = false;

  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    widget.controller.addListener(_refresh);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..forward();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    _animationController.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) {
      setState(() {});
    }
  }

  int _timeToMinutes(TimeOfDay time) {
    return time.hour * 60 + time.minute;
  }

  bool _isTimeAllowed(TimeOfDay time) {
    if (widget.minimumTime != null &&
        _timeToMinutes(time) < _timeToMinutes(widget.minimumTime!)) {
      return false;
    }

    if (widget.maximumTime != null &&
        _timeToMinutes(time) > _timeToMinutes(widget.maximumTime!)) {
      return false;
    }

    for (final range in widget.disabledRanges) {
      if (_timeToMinutes(time) >= _timeToMinutes(range.start) &&
          _timeToMinutes(time) <= _timeToMinutes(range.end)) {
        return false;
      }
    }

    return true;
  }

  void _handlePan(Offset localPosition) {
    final center = Offset(widget.size / 2, widget.size / 2);

    final angle = atan2(
      localPosition.dy - center.dy,
      localPosition.dx - center.dx,
    );

    final time = ProgressiveTimePickerUtils.angleToTime(angle);

    if (!_isTimeAllowed(time)) {
      return;
    }

    if (isDraggingStart) {
      widget.controller.updateStart(time);
      widget.onStartChanged?.call(time);
    }

    if (isDraggingEnd) {
      widget.controller.updateEnd(time);
      widget.onEndChanged?.call(time);
    }
  }

  void _detectHandle(Offset localPosition) {
    final center = Offset(widget.size / 2, widget.size / 2);
    final radius = widget.size / 2 - widget.style.strokeWidth;

    final startPoint = ProgressiveTimePickerUtils.pointOnCircle(
      center,
      radius,
      ProgressiveTimePickerUtils.timeToAngle(widget.controller.startTime),
    );

    final endPoint = ProgressiveTimePickerUtils.pointOnCircle(
      center,
      radius,
      ProgressiveTimePickerUtils.timeToAngle(widget.controller.endTime),
    );

    isDraggingStart =
        (localPosition - startPoint).distance < widget.style.handleRadius + 12;

    isDraggingEnd =
        (localPosition - endPoint).distance < widget.style.handleRadius + 12;
  }

  String _formatTime(TimeOfDay time) {
    if (widget.is24HourMode) {
      return time.format(context);
    }

    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final duration = widget.controller.selectedDuration;

    final startAngle = ProgressiveTimePickerUtils.timeToAngle(
      widget.controller.startTime,
    );

    final endAngle = ProgressiveTimePickerUtils.timeToAngle(
      widget.controller.endTime,
    );

    return GestureDetector(
      onPanStart: (details) {
        _detectHandle(details.localPosition);
        widget.onDragStart?.call();
      },
      onPanUpdate: (details) {
        _handlePan(details.localPosition);
      },
      onPanEnd: (_) {
        isDraggingStart = false;
        isDraggingEnd = false;
        widget.onDragEnd?.call();
      },
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: widget.enableAnimation
                ? Curves.easeOut.transform(_animationController.value)
                : 1,
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: Size(widget.size, widget.size),
                    painter: ProgressiveTimePickerPainter(
                      startAngle: startAngle,
                      endAngle: endAngle,
                      style: widget.style,
                      showTicks: widget.showTicks,
                      enableGradient: widget.enableGradient,
                      showHandleLabels: widget.showHandleLabels,
                      progressGradient: widget.style.progressGradient,
                      startLabel: _formatTime(widget.controller.startTime),
                      endLabel: _formatTime(widget.controller.endTime),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${_formatTime(widget.controller.startTime)} - ${_formatTime(widget.controller.endTime)}',
                        style: widget.style.timeTextStyle ??
                            TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: widget.style.textColor,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${duration.inHours}h ${duration.inMinutes.remainder(60)}m',
                        style: widget.style.centerTextStyle ??
                            TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: widget.style.centerTextColor,
                            ),
                      ),
                      if (widget.showAmPmLabels && !widget.is24HourMode)
                        const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Text(
                            'AM / PM',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class TimeRange {
  final TimeOfDay start;
  final TimeOfDay end;

  const TimeRange({
    required this.start,
    required this.end,
  });
}
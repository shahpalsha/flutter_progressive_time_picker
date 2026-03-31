import 'package:flutter/material.dart';

class ProgressiveTimePickerController extends ChangeNotifier {
  TimeOfDay startTime;
  TimeOfDay endTime;

  ProgressiveTimePickerController({
    required this.startTime,
    required this.endTime,
  });

  void updateStart(TimeOfDay time) {
    startTime = time;
    notifyListeners();
  }

  void updateEnd(TimeOfDay time) {
    endTime = time;
    notifyListeners();
  }

  Duration get selectedDuration {
    final start = Duration(
      hours: startTime.hour,
      minutes: startTime.minute,
    );

    final end = Duration(
      hours: endTime.hour,
      minutes: endTime.minute,
    );

    return end - start;
  }
}

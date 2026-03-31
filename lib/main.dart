import 'package:flutter/material.dart';
import 'package:flutter_progressive_time_picker/flutter_progressive_time_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProgressivePickerDemo(),
    );
  }
}

class ProgressivePickerDemo extends StatefulWidget {
  const ProgressivePickerDemo({super.key});

  @override
  State<ProgressivePickerDemo> createState() => _ProgressivePickerDemoState();
}

class _ProgressivePickerDemoState extends State<ProgressivePickerDemo> {
  late ProgressiveTimePickerController controller;

  @override
  void initState() {
    super.initState();

    controller = ProgressiveTimePickerController(
      startTime: const TimeOfDay(hour: 9, minute: 0),
      endTime: const TimeOfDay(hour: 18, minute: 30),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text('Flutter Progressive Time Picker',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: ProgressiveTimePicker(
          controller: controller,
          size: 320,
          is24HourMode: false,
          showAmPmLabels: true,
          showTicks: true,
          enableGradient: true,
          showHandleLabels: true,
          minimumTime: const TimeOfDay(hour: 6, minute: 0),
          maximumTime: const TimeOfDay(hour: 23, minute: 0),
          disabledRanges: const [
            TimeRange(
              start: TimeOfDay(hour: 13, minute: 0),
              end: TimeOfDay(hour: 14, minute: 0),
            ),
          ],
          style: ProgressiveTimePickerStyle(
            activeColor: Colors.teal,
            inactiveColor: Colors.teal.shade100,
            strokeWidth: 18,
            handleRadius: 14,
            progressGradient: const LinearGradient(
              colors: [
                Colors.teal,
                Colors.cyan,
                Colors.blue,
              ],
            ),
            timeTextStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            centerTextStyle: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          onStartChanged: (time) {
            debugPrint('Start Time: ${time.format(context)}');
          },
          onEndChanged: (time) {
            debugPrint('End Time: ${time.format(context)}');
          },
          onDragStart: () {
            debugPrint('Dragging Started');
          },
          onDragEnd: () {
            debugPrint('Dragging Ended');
          },
        ),
      ),
    );
  }
}

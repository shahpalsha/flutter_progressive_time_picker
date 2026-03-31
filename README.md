# ⏰ flutter_progressive_time_picker
```
flutter_progressive_time_picker is a beautiful and customizable circular time range picker for Flutter.

It allows users to select a start time and end time by dragging handles around a circular clock interface.

The library supports 12-hour and 24-hour formats, animated dragging, gradient progress arcs, tick marks, minimum and maximum time limits, disabled time ranges, AM/PM labels, and customizable handle labels.

Developers can easily create modern scheduling, booking, meeting, sleep tracking, work shift, and alarm picker interfaces for Android, iOS, Web, and Desktop.
```

---

## ✨ Features
```
- ⏱ Circular Start & End Time Selection
- 🕐 12 Hour & 24 Hour Mode
- 🌙 Optional AM / PM Labels
- 🎯 Draggable Start & End Handles
- 🎨 Gradient Progress Arc Support
- 📍 Start / End Handle Labels
- 📏 Minimum & Maximum Selectable Time
- 🚫 Disabled Time Ranges
- 🔢 Tick Marks Around Circle
- ⚡ Smooth Drag Animation
- 🎛 Fully Customizable Style
- 📱 Supports Android, iOS, Web & Desktop
```

---

## 📦 Installation

Add dependency in your `pubspec.yaml`

```
dependencies:
  flutter_progressive_time_picker:
    path: https://github.com/Excelsior-Technologies-Community/flutter_progressive_time_picker/tree/stage

```

Then run:

```
flutter pub get
```

---

## 🎬 Preview

https://github.com/user-attachments/assets/ee1f3fd1-55e5-4f6c-bf9d-f73c8520fe20

---

## 🗂 File Structure

```
flutter_progressive_time_picker/
│
├─ lib/
│   ├─ flutter_progressive_time_picker.dart
│   │   // Main library export file
│   │
│   ├─ main.dart
│   │    // Demo app showing all features
│   │
│   └─ src/
│       ├─ progressive_time_picker.dart
│       │   // Main time picker widget
│       │
│       ├─ progressive_time_picker_controller.dart
│       │   // Stores and updates start/end times
│       │
│       ├─ progressive_time_picker_style.dart
│       │   // Custom colors, text styles and gradients
│       │
│       ├─ progressive_time_picker_painter.dart
│       │   // Draws circle, arc, tick marks and handles
│       │
│       └─ progressive_time_picker_utils.dart
│           // Helper methods for time-angle conversion
│
│
├─ README.md
│   // Package documentation
│
├─ LICENSE
│   // Open source license file
│
└─ pubspec.yaml
    // Package configuration file
```

---

## 🚀 How To Use

### 1️⃣ Import Package

```
import 'package:flutter_progressive_time_picker/flutter_progressive_time_picker.dart';
```

### 2️⃣ Create Controller

```
final controller = ProgressiveTimePickerController(
  startTime: const TimeOfDay(hour: 9, minute: 0),
  endTime: const TimeOfDay(hour: 18, minute: 30),
);
```

### 3️⃣ Basic Time Picker

```
ProgressiveTimePicker(
  controller: controller,
)
```

### 4️⃣ Full Featured Time Picker

```
ProgressiveTimePicker(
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
    inactiveColor: Color(0xFFE0E0E0),
    strokeWidth: 18,
    handleRadius: 14,
    progressGradient: const LinearGradient(
      colors: [
        Colors.teal,
        Colors.cyan,
        Colors.blue,
      ],
    ),
  ),
  onStartChanged: (time) {
    debugPrint('Start Time: ${time.format(context)}');
  },
  onEndChanged: (time) {
    debugPrint('End Time: ${time.format(context)}');
  },
)
```

---

## 🎛 ProgressiveTimePicker Properties

| Property         | Description                          |
| ---------------- | ------------------------------------ |
| controller       | Controls selected start and end time |
| size             | Size of circular picker              |
| is24HourMode     | Enable 24-hour format                |
| showAmPmLabels   | Show AM / PM label below time        |
| showTicks        | Show tick marks around circle        |
| enableGradient   | Enable gradient arc                  |
| showHandleLabels | Show labels near handles             |
| minimumTime      | Earliest selectable time             |
| maximumTime      | Latest selectable time               |
| disabledRanges   | Block specific time ranges           |
| onStartChanged   | Callback when start time changes     |
| onEndChanged     | Callback when end time changes       |
| onDragStart      | Callback when dragging begins        |
| onDragEnd        | Callback when dragging ends          |

---

## 🎨 ProgressiveTimePickerStyle Properties

| Property          | Description                    |
| ----------------- | ------------------------------ |
| activeColor       | Active arc and handle color    |
| inactiveColor     | Background circle color        |
| textColor         | Main time text color           |
| centerTextColor   | Duration text color            |
| tickColor         | Tick marks color               |
| handleBorderColor | Border around handles          |
| strokeWidth       | Thickness of circular arc      |
| handleRadius      | Size of drag handles           |
| tickLength        | Length of tick marks           |
| tickWidth         | Width of tick marks            |
| progressGradient  | Gradient for active arc        |
| timeTextStyle     | Style for top time text        |
| centerTextStyle   | Style for center duration text |
| handleLabelStyle  | Style for start/end labels     |

---

## 📄 MIT License

```
Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files to deal in the Software without restriction.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
```

import 'package:flutter/material.dart';

class TimeSlot {
  final TimeOfDay start;
  final TimeOfDay end;
  final DateTime date;
  final bool isAvailable;

  TimeSlot({
    required this.start,
    required this.end,
    required this.date,
    this.isAvailable = true,
  });
}

List<TimeSlot> generateDailyTimeSlots(DateTime date) {
  final List<TimeSlot> slots = [];
  for (int hour = 0; hour < 24; hour++) {
    for (int minute = 0; minute < 60; minute += 30) {
      final start = TimeOfDay(hour: hour, minute: minute);
      final end = TimeOfDay(
        hour: hour + (minute == 30 ? 1 : 0),
        minute: (minute + 30) % 60,
      );
      slots.add(TimeSlot(start: start, end: end, date: date));
    }
  }
  return slots;
}

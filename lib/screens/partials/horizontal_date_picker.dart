import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:toast/style/color_constants.dart';

class HorizontalWeekDatePicker extends StatefulWidget {
  final Function(DateTime)? onDateSelected;

  const HorizontalWeekDatePicker({super.key, this.onDateSelected});

  @override
  _HorizontalWeekDatePickerState createState() =>
      _HorizontalWeekDatePickerState();
}

class _HorizontalWeekDatePickerState extends State<HorizontalWeekDatePicker> {
  DateTime _startOfWeek = _getStartOfWeek(DateTime.now());
  DateTime? _selectedDate;

  static DateTime _getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  void _changeWeek(int offset) {
    setState(() {
      _startOfWeek = _startOfWeek.add(Duration(days: 7 * offset));
    });
  }

  List<DateTime> get _currentWeekDates {
    return List.generate(7, (index) => _startOfWeek.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final monthYear = DateFormat('MMMM yyyy').format(_startOfWeek);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.chevron_left),
                onPressed: () => _changeWeek(-1),
              ),
              Text(
                monthYear,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(Icons.chevron_right),
                onPressed: () => _changeWeek(1),
              ),
            ],
          ),
        ),

        SizedBox(
          height: 70,
          child: Row(
            children:
                _currentWeekDates.map((date) {
                  final isSelected =
                      _selectedDate != null &&
                      date.year == _selectedDate!.year &&
                      date.month == _selectedDate!.month &&
                      date.day == _selectedDate!.day;

                  final isToday =
                      date.year == today.year &&
                      date.month == today.month &&
                      date.day == today.day;

                  final isPast = date.isBefore(
                    DateTime(today.year, today.month, today.day),
                  );

                  final dayColor =
                      (isSelected || isToday)
                          ? ColorConstants.iconMainColor
                          : ColorConstants.iconDisableColor;

                  final bgColor =
                      isSelected
                          ? ColorConstants.timeContainerColor
                          : isToday
                          ? Colors.white
                          : Colors.transparent;

                  return Expanded(
                    child: GestureDetector(
                      onTap:
                          isPast
                              ? null
                              : () {
                                setState(() {
                                  _selectedDate = date;
                                });
                                widget.onDateSelected?.call(date);
                              },
                      child: Opacity(
                        opacity: isPast ? 0.3 : 1.0,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat(
                                'EE',
                              ).format(date).substring(0, 2).toUpperCase(),
                              style: TextStyle(
                                fontSize: 12,
                                color: ColorConstants.iconMainColor,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 32,
                              width: 32,
                              decoration: BoxDecoration(
                                color: bgColor,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                date.day.toString(),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: dayColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
      ],
    );
  }
}

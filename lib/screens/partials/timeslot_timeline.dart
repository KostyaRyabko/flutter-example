import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:toast/models/time_slot.dart';
import 'package:toast/screens/partials/painters/dashed_line_painter.dart';
import '../../style/color_constants.dart';

class TimeSlotTimeline extends StatelessWidget {
  final List<TimeSlot> slots;
  final List<TimeSlot> selectedSlots;
  final DateTime selectedDate;
  final void Function(TimeSlot slot) onSlotTap;

  const TimeSlotTimeline({
    Key? key,
    required this.slots,
    required this.selectedSlots,
    required this.selectedDate,
    required this.onSlotTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: slots.length,
      itemBuilder: (context, index) {
        return _buildTimelineSlot(context, slots[index], index);
      },
    );
  }

  Widget _buildTimelineSlot(BuildContext context, TimeSlot slot, int index) {
    final isSelected = selectedSlots.contains(slot);
    final timeFormatStart = slot.start.format(context);
    final timeFormatEnd = slot.end.format(context);
    final isLast = index == slots.length - 1;

    final now = DateTime.now();
    final isToday = selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;

    final slotStartDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      slot.start.hour,
      slot.start.minute,
    );
    final slotEndDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      slot.end.hour,
      slot.end.minute,
    );

    final isPastSlot = isToday && slotEndDateTime.isBefore(now);
    final isCurrentTimeSlot =
        isToday && slotStartDateTime.isBefore(now) && slotEndDateTime.isAfter(now);

    final dateLabel = DateFormat('dd.MMM.yyyy').format(selectedDate);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 45,
            child: Text(
              timeFormatStart,
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w500,
                color: ColorConstants.mainTextColor,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (isCurrentTimeSlot)
                      Positioned(
                        left: -1000,
                        right: -1000,
                        top: 4,
                        child: Container(
                          height: 1,
                          color: ColorConstants.iconTertiaryColor,
                        ),
                      ),
                    Icon(
                      Icons.circle,
                      size: 8.0,
                      color: isPastSlot
                          ? ColorConstants.introActiveDotColor
                          : isCurrentTimeSlot
                          ? ColorConstants.iconTertiaryColor
                          : ColorConstants.introActiveDotColor,
                    ),
                  ],
                ),
                if (!isLast)
                  CustomPaint(size: Size(0, 64), painter: DashedLinePainter()),
              ],
            ),
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: GestureDetector(
              onTap: isPastSlot ? null : () => onSlotTap(slot),
              child: Container(
                alignment: Alignment.centerLeft,
                margin: const EdgeInsets.only(top: 15.0),
                padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
                decoration: BoxDecoration(
                  color: isPastSlot ? ColorConstants.unActiveIconColor : Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: isPastSlot
                    ? Center(
                  child: Text(
                    'Unavailable',
                    style: TextStyle(
                      fontSize: 16,
                      color: ColorConstants.textDisableColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
                    : Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      margin: const EdgeInsets.only(right: 8.0),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? ColorConstants.customCheckBoxFillColor
                            : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? ColorConstants.customCheckBoxFillColor
                              : ColorConstants.introActiveDotColor,
                          width: 1.0,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, size: 12.0, color: Colors.white)
                          : null,
                    ),
                    Expanded(
                      child: isSelected
                          ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            '$timeFormatStart - $timeFormatEnd',
                            style: TextStyle(
                              fontSize: 16.0,
                              color: ColorConstants.inputTextFocusColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            ' $dateLabel',
                            style: const TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      )
                          : Center(
                        child: Text(
                          'Available',
                          style: TextStyle(
                            fontSize: 16.0,
                            color: ColorConstants.secondaryTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

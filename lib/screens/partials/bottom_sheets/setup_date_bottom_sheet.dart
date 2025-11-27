import 'package:flutter/material.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/models/time_slot.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';
import '../horizontal_date_picker.dart';
import '../timeslot_timeline.dart';

class SetupDateBottomSheet extends StatefulWidget {
  final String title;
  final String bottomButtonTitle;
  final bool isShowBottomContainer;
  final bool isShowCloseButton;
  final bool isShowSlectedItems;
  final bool isMultiSelect;
  final Function(List<TimeSlot>) onResult;

  const SetupDateBottomSheet({
    super.key,
    this.isShowBottomContainer = true,
    this.isShowCloseButton = true,
    this.isShowSlectedItems = true,
    required this.title,
    this.isMultiSelect = false,
    required this.onResult,
    this.bottomButtonTitle = 'Done',
  });

  @override
  State<SetupDateBottomSheet> createState() => _SetupDateBottomSheetState();
}

class _SetupDateBottomSheetState extends State<SetupDateBottomSheet> {
  final List<TimeSlot> _timeSlots = [];
  final List<TimeSlot> _selectedSlots = [];
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _generateTimeSlots();
  }

  void _generateTimeSlots() {
    _timeSlots.clear();
    _selectedSlots.clear();
    _timeSlots.addAll(generateDailyTimeSlots(_selectedDate));
    setState(() {});
  }

  void _toggleSlotSelection(TimeSlot slot) {
    setState(() {
      if (_selectedSlots.contains(slot)) {
        _selectedSlots.remove(slot);
      } else {
        if (!widget.isMultiSelect) _selectedSlots.clear();
        _selectedSlots.add(slot);
      }
    });
  }

  void _onDone() {
    widget.onResult(_selectedSlots);
  }

  Widget _topContainer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 55.0,
          decoration: BoxDecoration(
            color: ColorConstants.backgroundSurfaceColor,
          ),
          child: Padding(
            padding: const EdgeInsets.only(right: 25.0),
            child: Row(
              children: [
                widget.isShowCloseButton ? PopCloseButton() : Container(),
                Expanded(
                  child: Center(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: ColorConstants.mainTextColor,
                        fontSize: 20.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'This is the free time of Alexander McQueen. Select max 3 time slot',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.0,
              color: ColorConstants.mainTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: HorizontalWeekDatePicker(
            onDateSelected: (date) {
              _selectedDate = date;
              _generateTimeSlots();
            },
          ),
        ),
        Divider(),
      ],
    );
  }

  Widget _bottomContainer() {
    return Container(
      width: double.infinity,
      height: 86.0,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 10.0,
            offset: Offset(0, -2.0),
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            widget.isShowSlectedItems
                ? Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: ColorConstants.customCheckBoxFillColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.check, size: 12.0, color: Colors.white),
                    ),
                    SizedBox(width: 8.0),
                    Text(
                      '${_selectedSlots.length} selected',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.mainTextColor,
                      ),
                    ),
                  ],
                )
                : Container(),
            MainButton(
              width: 68.0,
              height: 40.0,
              buttonFontSize: 14.0,
              buttonFontWeight: FontWeight.w600,
              title: widget.bottomButtonTitle,
              isShadow: false,
              type: ButtonType.enabledButton,
              onPressedButton: _onDone,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.95,
      maxChildSize: 0.95,
      minChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.0),
            topRight: Radius.circular(32.0),
          ),
          child: Container(
            color: ColorConstants.backgroundSurfaceColor,
            child: Column(
              children: [
                _topContainer(),
                Expanded(
                  child: TimeSlotTimeline(
                    slots: _timeSlots,
                    selectedSlots: _selectedSlots,
                    selectedDate: _selectedDate,
                    onSlotTap: _toggleSlotSelection,
                  ),
                ),
                if (widget.isShowBottomContainer) _bottomContainer(),
              ],
            ),
          ),
        );
      },
    );
  }
}

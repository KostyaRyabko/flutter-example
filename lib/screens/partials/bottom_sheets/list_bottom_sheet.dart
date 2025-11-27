import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/input_text.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/screens/partials/pop_close_button.dart';
import 'package:toast/style/color_constants.dart';

class ListBottomSheet extends StatefulWidget {
  final List<dynamic> bottomSheetList;
  final String title;
  final String bottomButtonTitle;
  final bool isShowBottomContainer;
  final bool isShowCloseButton;
  final bool isShowSearchBar;
  final bool isShowSlectedItems;
  final bool isMultiSelect;

  final Function(List<dynamic>) onResult;
  const ListBottomSheet({
    super.key,
    required this.bottomSheetList,
    this.isShowBottomContainer = true,
    this.isShowCloseButton = true,
    this.isShowSearchBar = false,
    this.isShowSlectedItems = true,
    required this.title,
    this.isMultiSelect = false,
    required this.onResult,
    this.bottomButtonTitle = 'Done',
  });

  @override
  State<ListBottomSheet> createState() => _ListBottomSheetState();
}

class _ListBottomSheetState extends State<ListBottomSheet> {
  StateSetter? _setStateSB;
  List<dynamic> searchList = [];
  final List<int> _selectedIndexes = [];

  _selectListAction(int index) {
    if (_setStateSB != null) {
      _setStateSB!(() {
        if (_selectedIndexes.asMap().containsValue(index)) {
          _selectedIndexes.remove(index);
          return;
        }
        if (widget.isMultiSelect) {
          _selectedIndexes.add(index);
          return;
        }
        if (_selectedIndexes.length == 1) {
          _selectedIndexes.clear();
        }
        _selectedIndexes.add(index);
      });
    }
  }

  _doneListAction() {
    List<dynamic> tempList = [];
    final currentList =
        searchList.isNotEmpty ? searchList : widget.bottomSheetList;
    for (var i = 0; i < _selectedIndexes.length; i++) {
      if (currentList.asMap().containsKey(_selectedIndexes[i])) {
        tempList.add(currentList[_selectedIndexes[i]]);
      }
    }
    widget.onResult(tempList);
  }

  Widget _topContainer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 55.0,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32.0),
              topRight: Radius.circular(32.0),
            ),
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
        padding: const EdgeInsets.only(right: 20.0, left: 20.0),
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
                      '${_selectedIndexes.length} selected',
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
              onPressedButton: () {
                _doneListAction();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _listSheet(ScrollController scrollController, StateSetter setStateSB) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topContainer(),
            if (widget.isShowSearchBar)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: SizedBox(
                  height: 76.0,
                  child: Center(
                    child: InputText(
                      hintText: 'Enter...',
                      hintStyle: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                      suffix: SvgPicture.asset('assets/images/search_icon.svg'),
                      onChanged: (enteredText) {
                        setStateSB(() {
                          searchList =
                              widget.bottomSheetList.where((item) {
                                final countryTitle = item.title.toLowerCase();
                                final searchText = enteredText.toLowerCase();
                                return countryTitle.contains(searchText);
                              }).toList();
                          _selectedIndexes.clear();
                        });
                      },
                    ),
                  ),
                ),
              ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: ListView.builder(
              controller: scrollController,
              itemCount:
                  searchList.isEmpty
                      ? widget.bottomSheetList.length
                      : searchList.length,
              itemBuilder: (_, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        onTap: () {
                          _selectListAction(index);
                        },
                        minVerticalPadding: 0,
                        contentPadding: EdgeInsets.zero,
                        title: Container(
                          alignment: Alignment.centerLeft,
                          height: 52.0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  searchList.isEmpty
                                      ? '${widget.bottomSheetList[index].title} ${widget.bottomSheetList[index].value}'
                                      : '${searchList[index].title} ${searchList[index].value}',
                                  style: TextStyle(
                                    color:
                                        _selectedIndexes.asMap().containsValue(
                                              index,
                                            )
                                            ? ColorConstants.inputTextFocusColor
                                            : ColorConstants.mainTextColor,
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              _selectedIndexes.asMap().containsValue(index)
                                  ? SvgPicture.asset(
                                    'assets/images/sign_up/sign_up_select.svg',
                                  )
                                  : Container(),
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setStateSB) {
        _setStateSB = setStateSB;
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            DraggableScrollableSheet(
              initialChildSize: 0.95,
              maxChildSize: 0.95,
              minChildSize: 0.95,
              expand: false,
              builder: (context, scrollController) {
                return _listSheet(scrollController, setStateSB);
              },
            ),
            if (widget.isShowBottomContainer) _bottomContainer(),
          ],
        );
      },
    );
  }
}

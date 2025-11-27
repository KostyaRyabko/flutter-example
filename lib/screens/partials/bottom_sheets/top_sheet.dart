import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/screens/partials/intro_dots.dart';

class TopSheet {
  static showTopModalSheet(
    BuildContext context,
    List<Widget> containerList, {
    bool barrierDismissible = true,
    BorderRadiusGeometry? borderRadius,
    Duration transitionDuration = const Duration(milliseconds: 250),
    Color? backgroundColor,
    Color barrierColor = Colors.transparent,
    Offset startOffset = const Offset(0, -1.0),
    Curve curve = Curves.easeOutCubic,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      transitionDuration: transitionDuration,
      barrierLabel: MaterialLocalizations.of(context).dialogLabel,
      barrierColor: barrierColor,
      pageBuilder:
          (context, _, __) => Row(spacing: 10.0, children: containerList),
      transitionBuilder: (context, animation, _, child) {
        int index = 0;
        return SlideTransition(
          position: CurvedAnimation(
            parent: animation,
            curve: curve,
          ).drive(Tween<Offset>(begin: startOffset, end: Offset.zero)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.bottomLeft,
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: Material(
                      type:
                          backgroundColor == null
                              ? MaterialType.transparency
                              : MaterialType.canvas,
                      color: backgroundColor,
                      borderRadius: borderRadius,
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          20.0,
                          70.0,
                          20.0,
                          20.0,
                        ),
                        child: StatefulBuilder(
                          builder: (context, setState) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                NotificationListener<ScrollNotification>(
                                  onNotification: (ScrollNotification scroll) {
                                    final pixelsPerChild =
                                        scroll.metrics.maxScrollExtent /
                                        containerList.length;
                                    final count =
                                        (scroll.metrics.pixels / pixelsPerChild)
                                            .floor();
                                    if (count <= (containerList.length - 1)) {
                                      setState(() {
                                        index = count;
                                      });
                                    }

                                    return true;
                                  },
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: child,
                                  ),
                                ),
                                SizedBox(height: 10.0),
                                IntroDots(
                                  totalDotCount: containerList.length,
                                  currentDotIndex: index,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: GestureDetector(
                        onTap: () {
                          if (context.canPop()) {
                            context.pop();
                          }
                        },
                        child: Container(
                          width: 40.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/images/close_icon.svg',
                              width: 14.0,
                              height: 14.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

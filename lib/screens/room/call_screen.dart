import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/painters/circle_progress_painter.dart';
import 'package:toast/screens/partials/painters/timer_wave_animation.dart';
import 'package:toast/screens/partials/color_text_container.dart';
import 'package:toast/screens/partials/dialogs/main_dialog.dart';
import 'package:toast/screens/partials/main_button.dart';
import 'package:toast/style/color_constants.dart';

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen>
    with SingleTickerProviderStateMixin {
  final String _description = '60s audio call start in';
  static const int _totalSeconds = 60;
  late final AnimationController _controller;
  CallState _callState = CallState.audioWait;
  static const int _maxVideoOpacity = 150;
  static const double _maxVideoBlur = 25;
  int _currentVideoOpacity = _maxVideoOpacity;
  double _currentVideoBlur = _maxVideoBlur;
  static const int _videoCallMinutes = 5;
  StopWatchTimer _stopWatchTimer = StopWatchTimer();

  Timer? _timer;
  int _count = 5;

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (mounted) {
        if (_count == 0) {
          setState(() {
            switch (_callState) {
              case CallState.audioWait:
                _callState = CallState.audioCall;
                _count = 60;
              case CallState.audioCall:
                _callState = CallState.videoWait;
                _count = 5;
              case CallState.videoWait:
                _timer ?? _timer!.cancel();
                _startWatch();
                _callState = CallState.videoCall;
              case CallState.videoCall:
            }
          });
        } else {
          setState(() {
            _count--;
          });
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    _startAnimation();
  }

  @override
  void dispose() async {
    _timer ?? _timer!.cancel();
    _controller.dispose();
    super.dispose();
    await _stopWatchTimer.dispose();
    // print('_STOPWATCHTIMER: ${_stopWatchTimer}');
  }

  void _startAnimation() {
    _controller
      ..stop()
      ..reset()
      ..repeat(period: const Duration(seconds: 1));
    _startTimer();
  }

  void _startWatch() {
    _stopWatchTimer = StopWatchTimer(
      mode: StopWatchMode.countDown,
      presetMillisecond: StopWatchTimer.getMilliSecFromMinute(
        _videoCallMinutes,
      ),
      onEnded: () {
        _currentVideoOpacity = 0;
        _currentVideoBlur = 0;
        showDialog(
          context: context,
          builder: (context) {
            return MainDialog(
              content: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 44,
                            backgroundImage: AssetImage(
                              'assets/images/temp/avatar.png',
                            ),
                          ),
                          CircleAvatar(
                            radius: 44,
                            backgroundImage: AssetImage(
                              'assets/images/temp/profile0.jpeg',
                            ),
                          ),
                        ],
                      ),
                      SvgPicture.asset('assets/images/salute_icon.svg'),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
                    child: Text(
                      '🎊 Excellent',
                      style: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    'Both of you expend time keep to talk',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: MainButton(
                      title: 'Continue',
                      onPressedButton: () {
                        if (context.canPop()) {
                          context.pop();
                        }
                        context.pushReplacement(Routes.chat.path);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
    const opacityStep = _maxVideoOpacity / _videoCallMinutes;
    const blurStep = _maxVideoBlur / _videoCallMinutes;
    _stopWatchTimer.minuteTime.listen((value) {
      if (_videoCallMinutes == value) return;
      final correctingTime = value + 1;
      setState(() {
        _currentVideoOpacity = (opacityStep * correctingTime).round();
        _currentVideoBlur = blurStep * correctingTime;
      });
    });
    _stopWatchTimer.onStartTimer();
  }

  Widget _buildAudioCall() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Center(child: Container(color: ColorConstants.backgroundDarkColor)),
        Column(
          children: [
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    _buildAudioTitle(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.0,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(flex: 3, child: _buildAudioCenter()),
            Flexible(child: _buildAudioFooter()),
          ],
        ),
      ],
    );
  }

  String _buildAudioTitle() {
    switch (_callState) {
      case CallState.audioWait:
        return '🎉 You both are ready';
      case CallState.audioCall:
        return 'Cameron Williamson';
      case CallState.videoWait:
        return '';
      case CallState.videoCall:
        return '';
    }
  }

  Widget _buildAudioCenter() {
    switch (_callState) {
      case CallState.audioWait:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16.0,
              children: [
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage(
                        'assets/images/temp/avatar.png',
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/images/success_check_icon.svg',
                      width: 27,
                      height: 27,
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage(
                        'assets/images/temp/profile0.jpeg',
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/images/success_check_icon.svg',
                      width: 27,
                      height: 27
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            Text(
              _description,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.0,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            CustomPaint(
              painter: TimerWaveAnimation(_controller),
              child: SizedBox(
                width: 180,
                height: 180,
                child: Center(
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xFF7B562A),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        _count.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 50.0,
                          fontWeight: FontWeight.w600,
                          height: 1.16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case CallState.audioCall:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            CustomPaint(
              painter: CircleProgressPainter(
                strokeWidth: 4.0,
                strokeCap: StrokeCap.round,
                percentage: _count / _totalSeconds,
                gradientListColor: ColorConstants.iconBrandLinerGradient,
              ),
              child: SizedBox(
                width: 132,
                height: 132,
                child: Center(
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundImage: AssetImage(
                          'assets/images/temp/profile0.jpeg',
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: ColorConstants.foregroundAvatarColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              _count.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24.0,
                                fontWeight: FontWeight.w600,
                                height: 1.6,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SvgPicture.asset(
                        'assets/images/success_check_icon.svg',
                        width: 27,
                        height: 27,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 50.0),
            Text(
              'Audio call',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.0,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            Text(
              'Time is counting...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.0,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            Spacer(),
          ],
        );
      case CallState.videoWait:
        return Container();
      case CallState.videoCall:
        return Container();
    }
  }

  Widget _buildAudioFooter() {
    switch (_callState) {
      case CallState.audioWait:
        return Container();
      case CallState.audioCall:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16.0,
              children: [
                // SvgPicture.asset('assets/images/mute_icon.svg'),
                SvgPicture.asset('assets/images/end_call_icon.svg'),
              ],
            ),
          ],
        );
      case CallState.videoWait:
        return Container();
      case CallState.videoCall:
        return Container();
    }
  }

  Widget _buildVideoCall() {
    return Column(
      children: [
        Flexible(
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32.0),
                  topRight: Radius.circular(32.0),
                ),
                child: Stack(
                  children: [
                    Image.asset(
                      height: double.infinity,
                      width: double.infinity,
                      'assets/images/temp/profile0.jpeg',
                      fit: BoxFit.cover,
                    ),
                    BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: _currentVideoBlur,
                        sigmaY: _currentVideoBlur,
                      ),
                      child: Container(
                        color: Colors.black.withAlpha(_currentVideoOpacity),
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  _buildVideoTop(),
                  Flexible(flex: 3, child: _buildVideoCenter()),
                  Flexible(child: _buildVideoFooter()),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVideoCenter() {
    switch (_callState) {
      case CallState.audioWait:
      case CallState.audioCall:
        return Container();
      case CallState.videoWait:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '5 minutes video call start in',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.0,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            CustomPaint(
              painter: TimerWaveAnimation(_controller),
              child: SizedBox(
                width: 180,
                height: 180,
                child: Center(
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xFF7B562A),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        _count.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 50.0,
                          fontWeight: FontWeight.w600,
                          height: 1.16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case CallState.videoCall:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: ColorConstants.foregroundAvatarColor,
                shape: BoxShape.circle,
              ),
              width: 60,
              height: 60,
              child: Center(
                child: SizedBox(
                  width: 55,
                  height: 55,
                  child: CustomPaint(
                    painter: CircleProgressPainter(
                      strokeWidth: 3.0,
                      strokeCap: StrokeCap.round,
                      percentage: 0.75,
                      gradientListColor: ColorConstants.iconBrandLinerGradient,
                    ),
                    child: SizedBox(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/images/sand_watch.svg',
                            width: 13,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildVideoFooter() {
    switch (_callState) {
      case CallState.audioWait:
      case CallState.audioCall:
        return Container();
      case CallState.videoWait:
      case CallState.videoCall:
        return Padding(
          padding: const EdgeInsets.only(bottom: 60.0),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16.0,
              children: [
                SvgPicture.asset('assets/images/mute_icon.svg'),
                SvgPicture.asset('assets/images/end_call_icon.svg'),
              ],
            ),
          ),
        );
    }
  }

  Widget _buildVideoTop() {
    switch (_callState) {
      case CallState.audioWait:
      case CallState.audioCall:
        return Container();
      case CallState.videoWait:
      case CallState.videoCall:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _callState == CallState.videoCall
                ? Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: StreamBuilder<int>(
                      stream: _stopWatchTimer.rawTime,
                      initialData: _stopWatchTimer.rawTime.value,
                      builder: (context, snapshot) {
                        final value = snapshot.data!;
                        final displayTime = StopWatchTimer.getDisplayTime(
                          value,
                          minute: true,
                          second: true,
                          hours: false,
                          milliSecond: false,
                        );
                        return ColorTextContainer(
                          text: displayTime,
                          containerColor:
                              ColorConstants.backgroundInfoBlueColor,
                          verticalPadding: 4.0,
                          horizontalPadding: 8.0,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        );
                      },
                    ),
                  ),
                )
                : Container(),

            Padding(
              padding: const EdgeInsets.only(top: 20.0, right: 20.0),
              child: Align(
                alignment: Alignment.topRight,
                child: SizedBox(
                  width: 115.0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(16.0)),
                    child: AspectRatio(
                      aspectRatio: 0.75,
                      child: Image.asset(
                        'assets/images/temp/avatar.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildCall() {
    switch (_callState) {
      case CallState.audioWait:
      case CallState.audioCall:
        return _buildAudioCall();
      case CallState.videoWait:
      case CallState.videoCall:
        return _buildVideoCall();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.backgroundDarkColor,
      appBar:
          _callState == CallState.videoWait || _callState == CallState.videoCall
              ? AppBar(
                backgroundColor: ColorConstants.backgroundDarkColor,
                title: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Row(
                    spacing: 10.0,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage: AssetImage(
                          'assets/images/temp/profile0.jpeg',
                        ),
                      ),
                      Flexible(
                        child: Text(
                          'Cameron Williamson, 36',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : null,
      body: _buildCall(),
    );
  }
}

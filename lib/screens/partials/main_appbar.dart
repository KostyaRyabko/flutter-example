import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toast/constants/enums.dart';
import 'package:toast/screens/partials/favorite_button.dart';
import 'package:toast/style/color_constants.dart';

class MainAppbar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final String icon;

  MainAppbar({super.key, this.title = '', this.icon = ''})
    : preferredSize = Size.fromHeight(kToolbarHeight);

  @override
  final Size preferredSize;

  @override
  State<MainAppbar> createState() => _MainAppbarState();
}

class _MainAppbarState extends State<MainAppbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Builder(
        builder: (context) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Scaffold.of(context).openDrawer();
                    },
                    child: Container(
                      width: 40.0,
                      height: 40.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/images/drawer_icon.svg',
                          width: 16.0,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      FavoriteButton(
                        onPressedButton: () {
                          context.go(
                            '${Routes.home.path}/${Routes.userLikeYou.path}',
                          );
                        },
                      ),
                      // SizedBox(width: 10.0),
                      // FavoriteButton(onPressedButton: () {}),
                    ],
                  ),
                ],
              ),
              widget.title != ''
                  ? Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w700,
                      color: ColorConstants.mainTextColor,
                    ),
                  )
                  : SvgPicture.asset(widget.icon),
            ],
          );
        },
      ),
    );
  }
}

import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBarWidget extends StatefulWidget implements PreferredSizeWidget {
  final HomeBlocTeacher? bloc;
  const AppBarWidget({super.key, required this.bloc});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.cyan[50],
      leadingWidth: 240,
      leading:
          widget.bloc != null
              ? _leadingWidget()
              : MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => context.goNamed('home'),
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      Icon(Icons.school, size: 35, color: Colors.black),
                      SizedBox(width: 10),
                      Text(
                        "Edu Check",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      actions: [
        Container(margin: EdgeInsets.only(right: 15), child: _dropdownWidget()),
      ],
      elevation: 1, // ✅ Giữ elevation để có hiệu ứng nổi
      shadowColor: Colors.black.withAlpha(100), // ✅ Tăng độ đổ bóng
    );
  }

  PopupMenuButton<String> _dropdownWidget() {
    return PopupMenuButton<String>(
      color: Colors.white,
      offset: Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onSelected: (value) {
        if (value == 'profile') {
          widget.bloc!.navigateToProfilePage();
        } else
        if (value == 'logout') {
          widget.bloc!.logout();
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem<String>(
            value: 'profile',
            child: Text('Profile', style: TextStyle(color: Colors.black)),
          ),
          PopupMenuItem<String>(
            value: 'logout',
            child: Text('Logout', style: TextStyle(color: Colors.black)),
          ),
        ];
      },
      child: CircleAvatar(
        backgroundColor: Colors.grey,
        child: Icon(Icons.person, color: Colors.white),
      ),
    );
  }

  Widget _leadingWidget() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: IconButton(
            onPressed: () {
              widget.bloc!.changeStatusSideBar();
            },
            icon: Icon(Icons.density_medium_outlined),
          ),
        ),
        SizedBox(width: 20),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onDoubleTap: () => context.goNamed('/'),
            child: Row(
              children: [
                Icon(Icons.school, size: 35, color: Colors.black),
                SizedBox(width: 10),
                Text(
                  "Edu Check",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';

class SideBarWidget extends StatefulWidget {
  final HomeBlocTeacher bloc;
  const SideBarWidget({super.key, required this.bloc});

  @override
  State<SideBarWidget> createState() => _SideBarWidgetState();
}

class _SideBarWidgetState extends State<SideBarWidget> {
  final List<String> _listTitles = [
    'Introduction',
    'Schedule',
    'My Subject Offer',
  ];

  final List<IconData> _listIcons = [
    Icons.dashboard,
    Icons.calendar_today,
    Icons.calendar_month,
  ];

  int indexHover = -1;

  void _handleNavigation(int index) async {
    widget.bloc.updatePageIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: widget.bloc.statusSideBarStream,
      builder: (context, snapshot) {
        final isOpened = snapshot.data ?? false;
        if (snapshot.connectionState == ConnectionState.active) {
          if (isOpened) {
            return Container(
              width: MediaQuery.sizeOf(context).width * 0.2,
              decoration: BoxDecoration(color: Colors.cyan[50]),
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  Expanded(child: _buildListTitles()),
                ],
              ),
            );
          }
        }
        return Container(
          width: MediaQuery.sizeOf(context).width * 0.06,
          decoration: BoxDecoration(color: Colors.cyan[50]),
          child: Column(
            children: [
              const SizedBox(height: 15),
              Expanded(child: _buildListTitlesClose()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildListTitles() {
    return StreamBuilder<int>(
      stream: widget.bloc.pageIndexStream,
      builder: (context, snapshot) {
        final pageIndex = snapshot.data ?? -1;
        return StreamBuilder<List<int>>(
          stream: widget.bloc.listPageScheduleStream,
          builder: (context, snapshot) {
            final listPageSchedule = snapshot.data ?? [];
            return ListView.builder(
              itemCount: _listTitles.length,
              itemBuilder: (context, index) {
                final isSelected =
                    index == indexHover ||
                    index == pageIndex ||
                    (listPageSchedule.contains(index) &&
                        listPageSchedule.contains(pageIndex));
                return MouseRegion(
                  onEnter: (_) => setState(() => indexHover = index),
                  onExit: (_) => setState(() => indexHover = -1),
                  child: _buildListTile(index, isSelected),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildListTitlesClose() {
    return StreamBuilder<int>(
      stream: widget.bloc.pageIndexStream,
      builder: (context, snapshot) {
        final pageIndex = snapshot.data ?? -1;
        return StreamBuilder<List<int>>(
          stream: widget.bloc.listPageScheduleStream,
          builder: (context, snapshot) {
            final listPageSchedule = snapshot.data ?? [];
            return ListView.builder(
              itemCount: _listTitles.length,
              itemBuilder: (context, index) {
                final isSelected =
                    index == indexHover ||
                    (listPageSchedule.contains(index) &&
                        listPageSchedule.contains(pageIndex)) ||
                    index == pageIndex;
                return MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (_) => setState(() => indexHover = index),
                  onExit: (_) => setState(() => indexHover = -1),
                  child: _buildListTileClose(index, isSelected),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildListTile(int index, bool isSelected) {
    final tile = ListTile(
      contentPadding: EdgeInsets.only(left: 20),
      leading: Icon(_listIcons[index], color: Colors.black, size: 25),
      title: Container(
        padding: EdgeInsets.only(left: 30),
        child: Text(
          _listTitles[index],
          style: const TextStyle(color: Colors.black, fontSize: 15),
        ),
      ),
      onTap: () => _handleNavigation(index),
    );

    return isSelected
        ? Card(
          color: Colors.white,
          elevation: 2,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: tile,
        )
        : tile;
  }

  Widget _buildListTileClose(int index, bool isSelected) {
    final tile = GestureDetector(
      onTap: () => _handleNavigation(index),
      child: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_listIcons[index], color: Colors.black, size: 25),
            SizedBox(height: 5),
            Text(
              getFirstWord(_listTitles[index]),
              style: const TextStyle(color: Colors.black, fontSize: 12),
            ),
          ],
        ),
      ),
    );

    return isSelected
        ? Card(
          elevation: 2,
          color: Colors.white,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: tile,
        )
        : tile;
  }

  String getFirstWord(String input) {
    return input.trim().split(' ').first;
  }
}

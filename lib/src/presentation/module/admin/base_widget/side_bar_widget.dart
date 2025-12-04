import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/domain/entities/page_item_entity.dart';
import 'package:flutter/material.dart';
import 'package:educheck_web/src/presentation/module/admin/home/home_bloc.dart';

class SideBarWidget extends StatefulWidget {
  final HomeBloc bloc;
  const SideBarWidget({super.key, required this.bloc});

  @override
  State<SideBarWidget> createState() => _SideBarWidgetState();
}

class _SideBarWidgetState extends State<SideBarWidget> {
  int indexHover = -1;

  void _handleNavigation(int index) {
    widget.bloc.navigateToPage(index);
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
              decoration: BoxDecoration(color: AppColors.background),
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
          decoration: BoxDecoration(color: AppColors.background),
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
        return StreamBuilder<List<PageItemEntity>>(
          stream: widget.bloc.listPageStream,
          builder: (context, snapshot) {
            final listTitles =
                snapshot.data?.map((e) => e.title).toList() ?? [];
            final listIcons = snapshot.data?.map((e) => e.icon).toList() ?? [];
            return ListView.builder(
              itemCount: listTitles.length,
              itemBuilder: (context, index) {
                final isSelected = index == indexHover || index == pageIndex;
                return MouseRegion(
                  onEnter: (_) => setState(() => indexHover = index),
                  onExit: (_) => setState(() => indexHover = -1),
                  child: _buildListTile(
                    index,
                    isSelected,
                    listIcons[index],
                    listTitles[index],
                  ),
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
        return StreamBuilder<List<PageItemEntity>>(
          stream: widget.bloc.listPageStream,
          builder: (context, snapshot) {
            final listTitles =
                snapshot.data?.map((e) => e.title).toList() ?? [];
            final listIcons = snapshot.data?.map((e) => e.icon).toList() ?? [];
            return ListView.builder(
              itemCount: listTitles.length,
              itemBuilder: (context, index) {
                final isSelected = index == indexHover || index == pageIndex;
                return MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (_) => setState(() => indexHover = index),
                  onExit: (_) => setState(() => indexHover = -1),
                  child: _buildListTileClose(
                    index,
                    isSelected,
                    listIcons[index],
                    listTitles[index],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildListTile(
    int index,
    bool isSelected,
    IconData icon,
    String title,
  ) {
    final tile = ListTile(
      contentPadding: EdgeInsets.only(left: 20),
      leading: Icon(icon, color: AppColors.primary, size: 25),
      title: Container(
        padding: EdgeInsets.only(left: 30),
        child: Text(
          title,
          style: const TextStyle(color: AppColors.primary, fontSize: 15),
        ),
      ),
      onTap: () => _handleNavigation(index),
    );

    return isSelected
        ? Card(
          color: AppColors.card,
          elevation: 2,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: tile,
        )
        : tile;
  }

  Widget _buildListTileClose(
    int index,
    bool isSelected,
    IconData icon,
    String title,
  ) {
    final tile = GestureDetector(
      onTap: () => _handleNavigation(index),
      child: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.primary, size: 25),
            SizedBox(height: 5),
            Text(
              getFirstWord(title),
              style: const TextStyle(color: AppColors.primary, fontSize: 12),
            ),
          ],
        ),
      ),
    );

    return isSelected
        ? GestureDetector(
          onTap: () => _handleNavigation(index),
          child: Card(
            color: AppColors.card,
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: tile,
          ),
        )
        : tile;
  }

  String getFirstWord(String input) {
    return input.trim().split(' ').first;
  }
}

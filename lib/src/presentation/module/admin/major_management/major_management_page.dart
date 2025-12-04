import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/pagination_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/major_management/major_management_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/major_management/widget/create_and_update_major_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/major_management/widget/search_major_widget.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class MajorManagementPage extends StatefulWidget {
  const MajorManagementPage({super.key});

  @override
  State<MajorManagementPage> createState() => _MajorManagementPageState();
}

class _MajorManagementPageState extends State<MajorManagementPage> {
  final ScrollController _controller = ScrollController();
  final bloc = MajorManagementBloc(
    serviceLocator(),
    serviceLocator(),
    serviceLocator(),
    serviceLocator(),
    serviceLocator(),
    serviceLocator(),
  );
  @override
  void initState() {
    super.initState();
    bloc.initBloc();
  }

  @override
  void dispose() {
    super.dispose();
    bloc.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return RawScrollbar(
          controller: _controller,
          thumbVisibility: true,
          thickness: 10,
          radius: Radius.circular(8),
          thumbColor: Colors.grey,
          child: SingleChildScrollView(
            controller: _controller,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Container(
                  margin: EdgeInsets.fromLTRB(0, 15, 15, 0),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          TitlePageWidget(
                            nameTitle: "Major management",
                            sizeWidth: constraints.maxWidth,
                          ),
                          SizedBox(height: 10),
                          Card(
                            color: AppColors.card,
                            child: Container(
                              margin: EdgeInsets.fromLTRB(10, 15, 15, 15),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SearchMajorWidget(bloc: bloc),
                                  _buttonCreateMajorWidget(bloc),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Expanded(
                            child: Card(
                              color: AppColors.card,
                              child: Container(
                                margin: EdgeInsets.all(15),
                                child: Stack(
                                  children: [
                                    StreamBuilder<
                                      BaseEntity<PaginatedEntity<MajorEntity>>
                                    >(
                                      stream: bloc.listMajorStream,
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return _stateTableWaitingWidget();
                                        } else if (snapshot.hasError) {
                                          return _stateTableErrorWidget(
                                            snapshot,
                                          ); // Có lỗi xảy ra
                                        } else if (snapshot
                                                .data
                                                ?.data
                                                ?.data
                                                .isEmpty ??
                                            true) {
                                          return _stateTableEmptyData(); // Không có dữ liệu
                                        } else {
                                          final majors = snapshot.data;
                                          final rows =
                                              majors?.data?.data
                                                  .asMap()
                                                  .entries
                                                  .map((entry) {
                                                    int index = entry.key;
                                                    var data = entry.value;
                                                    return _buildDataRow(
                                                      data,
                                                      bloc,
                                                      index,
                                                    );
                                                  })
                                                  .toList();

                                          return Table(
                                            border: TableBorder.all(),
                                            columnWidths:
                                                const <int, TableColumnWidth>{
                                                  0: FlexColumnWidth(),
                                                  1: FlexColumnWidth(),
                                                  2: FixedColumnWidth(200),
                                                },
                                            defaultVerticalAlignment:
                                                TableCellVerticalAlignment
                                                    .middle,
                                            children: <TableRow>[
                                              _rowTitle(),
                                              ...?rows, // Sử dụng spread để chèn các hàng
                                            ],
                                          );
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 10),
                          StreamBuilder<
                            BaseEntity<PaginatedEntity<MajorEntity>>
                          >(
                            stream: bloc.listMajorStream,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return PaginationWidget(
                                  totalItems: 0,
                                  onPageChanged: (currentPage) {},
                                  itemsPerPage: 10,
                                  currentPage: 1,
                                );
                              } else if (snapshot.hasError) {
                                return PaginationWidget(
                                  totalItems: 0,
                                  onPageChanged: (currentPage) {},
                                  itemsPerPage: 10,
                                  currentPage: 1,
                                );
                              }
                              final item = snapshot.data?.data;
                              return PaginationWidget(
                                totalItems: item?.total ?? 0,
                                onPageChanged:
                                    (currentPage) =>
                                        bloc.updatePageMajor(currentPage),
                                itemsPerPage: item?.perPage ?? 10,
                                currentPage: item?.currentPage ?? 1,
                              );
                            },
                          ),
                        ],
                      ),
                      NotificationListenerWidget(
                        notificationStream: bloc.notificationDeleteMajorStream,
                        onNotificationShown: bloc.cleanNotificationStream,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Table _stateTableEmptyData() {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FixedColumnWidth(200),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableErrorWidget(
    AsyncSnapshot<BaseEntity<PaginatedEntity<MajorEntity>>> snapshot,
  ) {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FixedColumnWidth(200),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('Error: ${snapshot.error}')),
            SizedBox.shrink(),
            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableWaitingWidget() {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FixedColumnWidth(200),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
          ],
        ),
      ],
    );
  }

  SizedBox _buttonCreateMajorWidget(MajorManagementBloc bloc) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (context) =>
                    CreateAndUpdateMajorWidget(bloc: bloc, major: null),
          ).then((value) async {
            if (value == true) {
              await Future.delayed(Duration(milliseconds: 1000));
              await bloc.fetchMajorData();
            }
          });
        },
        icon: const Icon(Icons.add, color: AppColors.card),
        label: const Text("Create Major", style: AppTextStyles.button),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  TableRow _rowTitle() {
    return TableRow(
      decoration: BoxDecoration(color: AppColors.primary),
      children: <Widget>[
        Center(child: Text("Major Name", style: AppTextStyles.tableHeader)),
        Center(
          child: Text("Department Name", style: AppTextStyles.tableHeader),
        ),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(
    MajorEntity major,
    MajorManagementBloc bloc,
    int index,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(major.name ?? "", style: AppTextStyles.body),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(major.department?.name ?? "", style: AppTextStyles.body),
        ),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => CreateAndUpdateMajorWidget(
                          bloc: bloc,
                          major: major,
                        ),
                  ).then((value) async {
                    if (value == true) {
                      await Future.delayed(Duration(milliseconds: 1000));
                      await bloc.fetchMajorData();
                    }
                  });
                },
                icon: const Icon(Icons.edit, color: Colors.green),
                tooltip: "Edit",
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          title: Center(
                            child: Text(
                              "Are you sure you want to delete this major?",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
                              ),
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'Cancel'),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'OK'),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                  ).then((value) async {
                    if (value == "OK") {
                      await bloc.deleteMajor(major.id!);
                      await bloc.fetchMajorData();
                    }
                  });
                },
                icon: const Icon(Icons.delete, color: Colors.red),
                tooltip: "Delete",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

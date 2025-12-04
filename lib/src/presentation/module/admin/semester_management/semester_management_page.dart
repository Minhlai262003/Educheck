import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/pagination_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_content_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_title_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/semester_management/semester_management_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/semester_management/widget/create_and_update_semester_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/semester_management/widget/search_semester_widget.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class SemesterManagementPage extends StatefulWidget {
  const SemesterManagementPage({super.key});

  @override
  State<SemesterManagementPage> createState() => _SemesterManagementPageState();
}

class _SemesterManagementPageState extends State<SemesterManagementPage> {
  final ScrollController _controller = ScrollController();
  final bloc = SemesterManagementBloc(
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
                            nameTitle: "Semester management",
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
                                  SearchSemesterWidget(bloc: bloc),
                                  _buttonCreateSemesterWidget(bloc),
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
                                      BaseEntity<
                                        PaginatedEntity<SemesterEntity>
                                      >
                                    >(
                                      stream: bloc.listSemesterStream,
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return _stateTableWaitingWidget();
                                        } else if (snapshot.hasError) {
                                          return _stateTableErrorWidget(
                                            snapshot,
                                          );
                                        } else if (snapshot
                                                .data
                                                ?.data
                                                ?.data
                                                .isEmpty ??
                                            true) {
                                          return _stateTableEmptyData();
                                        } else {
                                          final semesters = snapshot.data;
                                          final rows =
                                              semesters?.data?.data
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
                                                  2: FlexColumnWidth(),
                                                  3: FlexColumnWidth(),
                                                  4: FixedColumnWidth(200),
                                                },
                                            defaultVerticalAlignment:
                                                TableCellVerticalAlignment
                                                    .middle,
                                            children: <TableRow>[
                                              _rowTitle(),
                                              ...?rows,
                                            ],
                                          );
                                        }
                                      },
                                    ),
                                    NotificationListenerWidget(
                                      notificationStream:
                                          bloc.notificationDeleteSemesterStream,
                                      onNotificationShown:
                                          bloc.cleanNotificationStream,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          StreamBuilder<
                            BaseEntity<PaginatedEntity<SemesterEntity>>
                          >(
                            stream: bloc.listSemesterStream,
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
                                        bloc.updatePageSemester(currentPage),
                                itemsPerPage: item?.perPage ?? 10,
                                currentPage: item?.currentPage ?? 1,
                              );
                            },
                          ),
                        ],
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

  TableRow _rowTitle() {
    return TableRow(
      decoration: BoxDecoration(color: AppColors.primary),
      children: <Widget>[
        RowTitleWidget(title: 'Semester Name'),
        RowTitleWidget(title: 'Batch Name'),
        RowTitleWidget(title: 'Start Date'),
        RowTitleWidget(title: 'End Date'),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(
    SemesterEntity semester,
    SemesterManagementBloc bloc,
    int index,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        RowContentWidget(content: semester.name ?? ""),
        RowContentWidget(content: semester.batch?.name ?? '-'),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            semester.startDate ?? DateTime.now().toString(),
          ),
        ),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            semester.endDate ?? DateTime.now().toString(),
          ),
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
                        (context) => CreateAndUpdateSemesterWidget(
                          bloc: bloc,
                          semesterEntity: semester,
                        ),
                  ).then((value) async {
                    if (value == true) {
                      await Future.delayed(Duration(milliseconds: 1000));
                      await bloc.fetchSemesterData();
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
                              "Are you sure you want to delete this semester?",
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
                      await bloc.deleteSemester(semester.id!);
                      await bloc.fetchSemesterData();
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

  Table _stateTableEmptyData() {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(200),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableErrorWidget(
    AsyncSnapshot<BaseEntity<PaginatedEntity<SemesterEntity>>> snapshot,
  ) {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(200),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('Error: ${snapshot.error}')),
            SizedBox.shrink(),
            SizedBox.shrink(),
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
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(200),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
          ],
        ),
      ],
    );
  }

  SizedBox _buttonCreateSemesterWidget(SemesterManagementBloc bloc) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (context) => CreateAndUpdateSemesterWidget(
                  bloc: bloc,
                  semesterEntity: null,
                ),
          ).then((value) async {
            if (value == true) {
              await Future.delayed(Duration(milliseconds: 1000));
              await bloc.fetchSemesterData();
            }
          });
        },
        icon: const Icon(Icons.add, color: AppColors.card),
        label: const Text("Create Semester", style: AppTextStyles.button),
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
}

import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/pagination_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_content_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_title_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/teacher_management/teacher_management_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/teacher_management/widget/create_and_update_teacher_page_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/teacher_management/widget/search_teacher_widget.dart';
import 'package:educheck_web/src/setup_locator.dart';

import 'package:flutter/material.dart';

class TeacherManagementPage extends StatefulWidget {
  const TeacherManagementPage({super.key});

  @override
  State<TeacherManagementPage> createState() => _TeacherManagementPageState();
}

class _TeacherManagementPageState extends State<TeacherManagementPage> {
  final ScrollController _controller = ScrollController();
  late TeacherManagementBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = TeacherManagementBloc(
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
    );
    bloc.initTeacherPage();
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
                            nameTitle: "Teacher management",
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
                                  SearchTeacherWidget(bloc: bloc),
                                  _buttonCreateTeacherWidget(bloc),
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
                                      BaseEntity<PaginatedEntity<TeacherEntity>>
                                    >(
                                      stream: bloc.listTeacherStream,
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
                                          final batches = snapshot.data;

                                          final rows =
                                              batches?.data?.data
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
                                                  0: FixedColumnWidth(200),
                                                  1: FixedColumnWidth(200),
                                                  2: FlexColumnWidth(),
                                                  3: FlexColumnWidth(),
                                                  4: FixedColumnWidth(200),
                                                  5: FlexColumnWidth(),
                                                  6: FlexColumnWidth(),
                                                  7: FixedColumnWidth(200),
                                                  8: FixedColumnWidth(100),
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
                            BaseEntity<PaginatedEntity<TeacherEntity>>
                          >(
                            stream: bloc.listTeacherStream,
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
                                        bloc.updatePageTeacher(currentPage),
                                itemsPerPage: item?.perPage ?? 10,
                                currentPage: item?.currentPage ?? 1,
                              );
                            },
                          ),
                        ],
                      ),
                      NotificationListenerWidget(
                        notificationStream:
                            bloc.notificationDeleteTeacherStream,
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
        0: FixedColumnWidth(200),
        1: FixedColumnWidth(200),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(200),
        5: FlexColumnWidth(),
        6: FlexColumnWidth(),
        7: FixedColumnWidth(200),
        8: FixedColumnWidth(100),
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
    AsyncSnapshot<BaseEntity<PaginatedEntity<TeacherEntity>>> snapshot,
  ) {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(200),
        1: FixedColumnWidth(200),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(200),
        5: FlexColumnWidth(),
        6: FlexColumnWidth(),
        7: FixedColumnWidth(200),
        8: FixedColumnWidth(100),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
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
        0: FixedColumnWidth(200),
        1: FixedColumnWidth(200),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(200),
        5: FlexColumnWidth(),
        6: FlexColumnWidth(),
        7: FixedColumnWidth(200),
        8: FixedColumnWidth(100),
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
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
          ],
        ),
      ],
    );
  }

  SizedBox _buttonCreateTeacherWidget(TeacherManagementBloc bloc) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (context) =>
                    CreateAndUpdateTeacherPageWidget(teacher: null, bloc: bloc),
          ).then((value) async {
            await Future.delayed(Duration(milliseconds: 1000));
            await bloc.fetchTeacherData();
          });
        },
        icon: const Icon(Icons.add, color: AppColors.card),
        label: const Text("Create Teacher", style: AppTextStyles.button),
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
        RowTitleWidget(title: 'Full name'),
        RowTitleWidget(title: 'Email'),
        RowTitleWidget(title: 'Gender'),
        RowTitleWidget(title: 'Birth date'),
        RowTitleWidget(title: 'Address'),
        RowTitleWidget(title: 'Phone number'),
        RowTitleWidget(title: 'Start working date'),
        RowTitleWidget(title: 'Department name'),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(
    TeacherEntity teacher,
    TeacherManagementBloc bloc,
    int index,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        RowContentWidget(content: teacher.fullName ?? ""),
        RowContentWidget(content: teacher.email ?? ""),
        RowContentWidget(content: teacher.gender == 0 ? "Male" : "Female"),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            teacher.dateOfBirth.toString(),
          ),
        ),
        RowContentWidget(content: teacher.address ?? ""),
        RowContentWidget(content: teacher.phoneNumber ?? ""),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            teacher.startWorkingDate.toString(),
          ),
        ),
        RowContentWidget(content: teacher.department?.name ?? ""),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => CreateAndUpdateTeacherPageWidget(
                          bloc: bloc,
                          teacher: teacher,
                        ),
                  ).then((value) async {
                    await bloc.fetchTeacherData();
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
                              "Are you sure you want to delete this teacher?",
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
                      await bloc.deleteTeacher(teacher.id!);
                      await Future.delayed(Duration(milliseconds: 1000));
                      await bloc.fetchTeacherData();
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

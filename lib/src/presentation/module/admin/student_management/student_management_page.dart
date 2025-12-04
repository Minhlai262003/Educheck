import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/student_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/pagination_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_content_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_title_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/student_management_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/widget/create_and_update_student_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/widget/import_list_students_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/widget/search_student_widget.dart';
import 'package:educheck_web/src/setup_locator.dart';

import 'package:flutter/material.dart';

class StudentManagementPage extends StatefulWidget {
  const StudentManagementPage({super.key});

  @override
  State<StudentManagementPage> createState() => _StudentManagementPageState();
}

class _StudentManagementPageState extends State<StudentManagementPage> {
  final ScrollController _controller = ScrollController();
  late StudentManagementBloc bloc;
  @override
  void initState() {
    super.initState();
    bloc = StudentManagementBloc(
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
    );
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
                            nameTitle: "Student management",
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
                                  SearchStudentWidget(bloc: bloc),
                                  Expanded(child: SizedBox()),
                                  _buttonImportStudentWidget(context),
                                  SizedBox(width: 10),
                                  _buttonCreateStudentWidget(bloc),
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
                                      BaseEntity<PaginatedEntity<StudentEntity>>
                                    >(
                                      stream: bloc.listStudentStream,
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
                            BaseEntity<PaginatedEntity<StudentEntity>>
                          >(
                            stream: bloc.listStudentStream,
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
                                        bloc.updatePageStudent(currentPage),
                                itemsPerPage: item?.perPage ?? 10,
                                currentPage: item?.currentPage ?? 1,
                              );
                            },
                          ),
                        ],
                      ),
                      NotificationListenerWidget(
                        notificationStream:
                            bloc.notificationDeleteStudentStream,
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

  SizedBox _buttonImportStudentWidget(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => ImportListStudentsWidget(bloc: bloc),
          ).then((value) async {
            if (value == true) {
              await Future.delayed(Duration(milliseconds: 2000));
              await bloc.fetchStudentData();
            }
          });
        },
        icon: const Icon(Icons.add, color: AppColors.card),
        label: const Text("Import List Students", style: AppTextStyles.button),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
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
    AsyncSnapshot<BaseEntity<PaginatedEntity<StudentEntity>>> snapshot,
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

  Widget _buttonCreateStudentWidget(StudentManagementBloc bloc) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (context) =>
                    CreateAndUpdateStudentWidget(bloc: bloc, student: null),
          ).then((value) async {
            if (value == true) {
              await Future.delayed(Duration(milliseconds: 1000));
              await bloc.fetchStudentData();
            }
          });
        },
        icon: const Icon(Icons.add, color: AppColors.card),
        label: const Text("Create Student", style: AppTextStyles.button),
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
        RowTitleWidget(title: 'Class name'),
        RowTitleWidget(title: 'Major name'),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(
    StudentEntity student,
    StudentManagementBloc bloc,
    int index,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        RowContentWidget(content: student.fullName),
        RowContentWidget(content: student.email),
        RowContentWidget(content: student.gender == 0 ? "Male" : "Female"),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            student.dateOfBirth.toString(),
          ),
        ),
        RowContentWidget(content: student.address ?? ""),
        RowContentWidget(content: student.phoneNumber ?? ""),
        // RowContentWidget(
        //   content: _formatIsoDateToYMD(student.enrollmentDate.toString()),
        // ),
        // RowContentWidget(
        //   content: _formatIsoDateToYMD(student.graduationDate.toString()),
        // ),
        RowContentWidget(content: student.classroom?.name ?? ""),
        RowContentWidget(content: student.major?.name ?? ""),

        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => CreateAndUpdateStudentWidget(
                          bloc: bloc,
                          student: student,
                        ),
                  ).then((value) async {
                    if (value == true) {
                      await bloc.fetchStudentData();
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
                              "Are you sure you want to delete this student?",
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
                      await bloc.deleteStudent(student.id!);
                      await Future.delayed(Duration(milliseconds: 1000));
                      await bloc.fetchStudentData();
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

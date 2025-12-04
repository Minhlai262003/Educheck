import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_content_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_title_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/roll_call/roll_call_bloc.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class RollCallPage extends StatefulWidget {
  final HomeBlocTeacher homeBloc;

  const RollCallPage({super.key, required this.homeBloc});

  @override
  State<RollCallPage> createState() => _RollCallPageState();
}

class _RollCallPageState extends State<RollCallPage> {
  late RollCallBloc bloc;
  int? currentScheduleId;
  @override
  void initState() {
    super.initState();
    bloc = RollCallBloc(serviceLocator(), serviceLocator());
    widget.homeBloc.currentScheduleStream.listen((schedule) {
      if (schedule != null) {
        bloc.fetchStudentScheduleData(schedule.id);
        currentScheduleId = schedule.id;
      }
    });
  }

  // @override
  // void dispose() {
  //   bloc.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan[50],
      body: StreamBuilder<ScheduleEntity?>(
        stream: widget.homeBloc.currentScheduleStream,
        builder: (context, snapshot) {
          final schedule = snapshot.data;

          return Padding(
            padding: const EdgeInsets.fromLTRB(0, 15, 15, 15),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final sizeWidth = constraints.maxWidth;
                final nameTitle =
                    "Roll Call ${schedule?.subject.name ?? "No Subject"} ${DateFormatter.formatStringDateTimeVN(schedule?.date ?? DateTime.now().toString())}";

                return Column(
                  children: [
                    _titleWidget(sizeWidth, schedule, nameTitle),
                    Expanded(
                      child: Card(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          child: SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: constraints.maxHeight,
                              ),
                              child: IntrinsicHeight(
                                child: Container(
                                  margin: EdgeInsets.fromLTRB(0, 15, 15, 0),
                                  child: Stack(
                                    children: [
                                      StreamBuilder<
                                        BaseEntity<List<StudentScheduleEntity>>
                                      >(
                                        stream: bloc.studentScheduleDataStream,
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
                                                  ?.data!
                                                  .isEmpty ??
                                              true) {
                                            return _stateTableEmptyData(); // Không có dữ liệu
                                          } else {
                                            final batches = snapshot.data;

                                            final rows =
                                                batches?.data
                                                    ?.asMap()
                                                    .entries
                                                    .map((entry) {
                                                      var data = entry.value;
                                                      int index = entry.key;
                                                      return _buildDataRow(
                                                        data,
                                                        index,
                                                      );
                                                    })
                                                    .toList();

                                            return Table(
                                              border: TableBorder.all(),
                                              columnWidths:
                                                  const <int, TableColumnWidth>{
                                                    0: FixedColumnWidth(260),
                                                    1: FixedColumnWidth(260),
                                                    2: FlexColumnWidth(),
                                                    3: FlexColumnWidth(),
                                                    4: FlexColumnWidth(),
                                                    5: FlexColumnWidth(),
                                                    6: FixedColumnWidth(100),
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
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }

  Card _titleWidget(
    double sizeWidth,
    ScheduleEntity? schedule,
    String nameTitle,
  ) {
    return Card(
      color: Colors.white,
      child: Container(
        margin: EdgeInsets.all(10),
        width: sizeWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Back button
            TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
              label: const Text(
                'Back',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
            ),
            Expanded(
              child: Center(child: Text(nameTitle, style: AppTextStyles.title)),
            ),
            const SizedBox(width: 100),
          ],
        ),
      ),
    );
  }

  Table _stateTableEmptyData() {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(260),
        1: FixedColumnWidth(260),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FlexColumnWidth(),
        5: FlexColumnWidth(),
        6: FixedColumnWidth(100),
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
            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableErrorWidget(
    AsyncSnapshot<BaseEntity<List<StudentScheduleEntity>>> snapshot,
  ) {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(260),
        1: FixedColumnWidth(260),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FlexColumnWidth(),
        5: FlexColumnWidth(),
        6: FixedColumnWidth(100),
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
        0: FixedColumnWidth(260),
        1: FixedColumnWidth(260),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FlexColumnWidth(),
        5: FlexColumnWidth(),
        6: FixedColumnWidth(100),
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
          ],
        ),
      ],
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
        RowTitleWidget(title: 'Phone number'),
        RowTitleWidget(title: 'Attendance'),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(StudentScheduleEntity student, int index) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        RowContentWidget(content: student.fullName ?? ""),
        RowContentWidget(content: student.email ?? ""),
        RowContentWidget(content: student.gender == 0 ? "Male" : "Female"),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            student.dateOfBirth.toString(),
          ),
        ),
        RowContentWidget(content: student.phoneNumber ?? ""),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child:
              student.hasAttended == true
                  ? Icon(Icons.circle, color: Colors.green)
                  : Icon(Icons.circle, color: Colors.grey),
        ),

        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              student.hasAttended == false
                  ? IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder:
                            (context) => AlertDialog(
                              title: Center(
                                child: Text(
                                  "Are you sure you want to roll call this student?",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 25,
                                  ),
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed:
                                      () => Navigator.pop(context, 'Cancel'),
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
                          await bloc
                              .markAttendanceStudent(
                                currentScheduleId!,
                                student.id!,
                              )
                              .then((_) async {
                                await bloc.fetchStudentScheduleData(
                                  currentScheduleId!,
                                );
                              });
                        }
                      });
                    },
                    icon: Icon(Icons.check_box, color: Colors.green),
                    tooltip: "Roll call",
                  )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      ],
    );
  }
}

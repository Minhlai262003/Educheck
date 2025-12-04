import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/student_subject_offer_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_content_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_title_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer_details/subject_offer_details_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer_details/widget/edit_point_widget.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class SubjectOfferDetails extends StatefulWidget {
  final int subjectOfferID;
  final String subjectName;
  const SubjectOfferDetails({
    super.key,
    required this.subjectOfferID,
    required this.subjectName,
  });

  @override
  State<SubjectOfferDetails> createState() => _SubjectOfferDetailsState();
}

class _SubjectOfferDetailsState extends State<SubjectOfferDetails> {
  final ScrollController _controller = ScrollController();
  late SubjectOfferDetailsBloc bloc;
  @override
  void initState() {
    super.initState();
    bloc = SubjectOfferDetailsBloc(serviceLocator(), serviceLocator());
    bloc.fetchStudentData(widget.subjectOfferID);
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
                          _titleWidget(
                            constraints.maxWidth,
                            "List Students Of ${widget.subjectName}",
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
                                        List<StudentSubjectOfferEntity>
                                      >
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
                                                ?.data!
                                                .isEmpty ??
                                            true) {
                                          return _stateTableEmptyData(); // Không có dữ liệu
                                        } else {
                                          final batches = snapshot.data;

                                          final rows =
                                              batches?.data!
                                                  .asMap()
                                                  .entries
                                                  .map((entry) {
                                                    int index = entry.key;
                                                    var data = entry.value;
                                                    return _buildDataRow(
                                                      data,
                                                      bloc,
                                                      index,
                                                      widget.subjectOfferID,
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
                                                  4: FixedColumnWidth(100),
                                                  5: FixedColumnWidth(100),
                                                  6: FixedColumnWidth(100),
                                                  7: FixedColumnWidth(100),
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

  Card _titleWidget(double sizeWidth, String nameTitle) {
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
        0: FixedColumnWidth(200),
        1: FixedColumnWidth(200),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(50),
        5: FixedColumnWidth(50),
        6: FixedColumnWidth(50),
        7: FixedColumnWidth(100),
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

            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableErrorWidget(
    AsyncSnapshot<BaseEntity<List<StudentSubjectOfferEntity>>> snapshot,
  ) {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(200),
        1: FixedColumnWidth(200),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FixedColumnWidth(50),
        5: FixedColumnWidth(50),
        6: FixedColumnWidth(50),
        7: FixedColumnWidth(100),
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
        4: FixedColumnWidth(50),
        5: FixedColumnWidth(50),
        6: FixedColumnWidth(50),
        7: FixedColumnWidth(100),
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
        RowTitleWidget(title: 'Birth date'),
        RowTitleWidget(title: 'Phone number'),
        RowTitleWidget(title: 'Attendance point'),
        RowTitleWidget(title: 'Check point'),
        RowTitleWidget(title: 'Final exam'),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(
    StudentSubjectOfferEntity student,
    SubjectOfferDetailsBloc bloc,
    int index,
    int subjectOfferID,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        RowContentWidget(content: student.fullName ?? ""),
        RowContentWidget(content: student.email ?? ""),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(
            student.dateOfBirth.toString(),
          ),
        ),
        RowContentWidget(content: student.phoneNumber ?? ""),
        RowContentWidget(
          content:
              student.score?.attendance != null
                  ? student.score!.attendance!.toString()
                  : "",
        ),
        RowContentWidget(
          content:
              student.score?.checkpoint != null
                  ? student.score!.checkpoint!.toString()
                  : "",
        ),
        RowContentWidget(
          content:
              student.score?.finalExam != null
                  ? student.score!.finalExam!.toString()
                  : "",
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
                        (context) => EditPointWidget(
                          subjectOfferID: subjectOfferID,
                          studentID: student.id!,
                          bloc: bloc,
                          attendance: student.score?.attendance,
                          checkPoint: student.score?.checkpoint,
                          finalExam: student.score?.finalExam,
                        ),
                  ).then((value) async {
                    if (value == true) {
                      await Future.delayed(Duration(milliseconds: 1000));
                      await bloc.fetchStudentData(subjectOfferID);
                    }
                  });
                },
                icon: const Icon(Icons.edit, color: Colors.green),
                tooltip: "Edit Point",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

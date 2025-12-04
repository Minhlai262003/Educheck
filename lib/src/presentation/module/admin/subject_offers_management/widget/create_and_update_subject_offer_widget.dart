import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_offers_management/subject_offers_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateSubjectOfferWidget extends StatefulWidget {
  final SubjectOffersManagementBloc bloc;
  final SubjectOffersEntity? subjectOffer;
  const CreateAndUpdateSubjectOfferWidget({
    super.key,
    required this.bloc,
    this.subjectOffer,
  });

  @override
  State<CreateAndUpdateSubjectOfferWidget> createState() =>
      _CreateAndUpdateSubjectOfferWidgetState();
}

class _CreateAndUpdateSubjectOfferWidgetState
    extends State<CreateAndUpdateSubjectOfferWidget> {
  int? selectedSubject;
  int? selectedClass;
  int? selectedSemester;
  int? selectedTeacher;
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  Future<void> _selectDate(
    Function(DateTime) onPicked,
    DateTime initDate,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initDate,
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => onPicked(picked));
    }
  }

  Widget _datePickerRow(
    String label,
    DateTime value,
    VoidCallback onTap,
    double width,
  ) {
    return Row(
      children: [
        _titleWidget(label),
        SizedBox(width: width),
        Text(DateFormatter.formatDateTimeVN(value)),
        IconButton(icon: Icon(Icons.calendar_month_outlined), onPressed: onTap),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    if (widget.subjectOffer != null) {
      selectedSubject = widget.subjectOffer!.subject?.id;
      selectedClass = widget.subjectOffer!.classes?.id;
      selectedSemester = widget.subjectOffer!.semester?.id;
      selectedTeacher = widget.subjectOffer!.teacher?.id;
      startDate = DateTime.parse(widget.subjectOffer!.startDate);
      endDate = DateTime.parse(widget.subjectOffer!.endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.subjectOffer != null
                  ? "Update Subject Offer"
                  : "Create Subject Offer",
              style: AppTextStyles.header,
            ),
          ),
          content: SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.6,
            width: MediaQuery.sizeOf(context).width * 0.3,
            child: LayoutBuilder(
              builder:
                  (context, constraints) => ListView(
                    children: [
                      SizedBox(height: 50),
                      _dropdownSubject(constraints.maxWidth),
                      SizedBox(height: 20),
                      _dropdownClass(constraints.maxWidth),
                      SizedBox(height: 20),
                      _dropdownSemester(constraints.maxWidth),
                      SizedBox(height: 20),
                      _dropdownTeacher(constraints.maxWidth),
                      SizedBox(height: 20),
                      _datePickerRow(
                        "Start Date",
                        startDate,
                        () => _selectDate((d) => startDate = d, startDate),
                        25,
                      ),
                      SizedBox(height: 20),

                      _datePickerRow(
                        "End Date",
                        endDate,
                        () => _selectDate((d) => endDate = d, endDate),
                        32,
                      ),
                    ],
                  ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder:
                      (_) => AlertDialog(
                        title: Text(
                          widget.subjectOffer != null
                              ? "Are you sure you want to update this subject offer?"
                              : "Are you sure you want to create a new subject offer?",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 25, color: Colors.black),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("Cancel"),
                          ),
                          TextButton(
                            onPressed:
                                () => // Close confirmation
                                    Navigator.pop(context, 'OK'),

                            child: Text("OK"),
                          ),
                        ],
                      ),
                ).then((value) async {
                  if (value == "OK") {
                    if (widget.subjectOffer != null) {
                      final result = await widget.bloc.updateSubjectOffer(
                        SubjectOffersEntity(
                          id: widget.subjectOffer!.id!,
                          subject: null,
                          classes: null,
                          semester: null,
                          teacher: null,
                          startDate:
                              startDate.toIso8601String().split('T').first,
                          endDate: endDate.toIso8601String().split('T').first,
                          createdAt: '',
                          updatedAt: '',
                        ),
                      );
                      if (result.success == true) {
                        Navigator.pop(context, true);
                      }
                    } else {
                      final result = await widget.bloc.createSubjectOffer(
                        SubjectOffersEntity(
                          id: null,
                          subject: null,
                          classes: null,
                          semester: null,
                          teacher: null,
                          startDate:
                              startDate.toIso8601String().split('T').first,
                          endDate: endDate.toIso8601String().split('T').first,
                          createdAt: null,
                          updatedAt: null,
                        ),
                      );
                      if (result.success == true) {
                        Navigator.pop(context, true);
                      }
                    }
                  }
                });
              },
              child: Text(widget.subjectOffer != null ? "Update" : "Create"),
            ),
          ],
        ),
        NotificationListenerWidget(
          notificationStream: widget.bloc.notificationStream,
          onNotificationShown: widget.bloc.cleanNotificationStream,
        ),
      ],
    );
  }

  Widget _dropdownSubject(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<SubjectEntity>>>(
      stream: widget.bloc.listSubjectStream,
      builder: (context, snapshot) {
        final listSubjects = snapshot.data;
        if (listSubjects?.data?.data.isEmpty ?? true) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              _titleWidget("Subject name"),
              SizedBox(height: 10),
              DropdownMenu<int>(
                width: sizeWidth,
                dropdownMenuEntries: const [],
                enabled: false,
                hintText: 'No data available',
              ),
            ],
          );
        }
        final subjects = listSubjects!.data!;
        selectedSubject ??= subjects.data.first.id;
        widget.bloc.updateValueSubject(selectedSubject!);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleWidget("Subject name"),
            SizedBox(height: 10),
            DropdownMenu<int>(
              width: sizeWidth,
              initialSelection: selectedSubject,
              leadingIcon: Icon(Icons.book),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              textStyle: AppTextStyles.caption,
              menuHeight: 400,
              dropdownMenuEntries:
                  subjects.data
                      .map(
                        (e) => DropdownMenuEntry(value: e.id!, label: e.name!),
                      )
                      .toList(),
              onSelected: (value) => setState(() => selectedSubject = value),
              hintText: "Select Subject",
            ),
          ],
        );
      },
    );
  }

  Widget _dropdownClass(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<ClassEntity>>>(
      stream: widget.bloc.listClassStream,
      builder: (context, snapshot) {
        final listClasses = snapshot.data;
        if (listClasses?.data?.data.isEmpty ?? true) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              _titleWidget("Class name"),
              SizedBox(height: 10),
              DropdownMenu<int>(
                width: sizeWidth,
                dropdownMenuEntries: const [],
                enabled: false,
                hintText: 'No data available',
              ),
            ],
          );
        }
        final classes = listClasses!.data!;
        selectedClass ??= classes.data.first.id;
        widget.bloc.updateValueClass(selectedClass!);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleWidget("Class name"),
            SizedBox(height: 10),
            DropdownMenu<int>(
              width: sizeWidth,
              initialSelection: selectedClass,
              leadingIcon: Icon(Icons.home),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              textStyle: AppTextStyles.caption,
              menuHeight: 400,
              dropdownMenuEntries:
                  classes.data
                      .map(
                        (e) => DropdownMenuEntry(value: e.id!, label: e.name!),
                      )
                      .toList(),
              onSelected: (value) => setState(() => selectedClass = value),
              hintText: "Select Class",
            ),
          ],
        );
      },
    );
  }

  Widget _dropdownSemester(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<SemesterEntity>>>(
      stream: widget.bloc.listSemesterStream,
      builder: (context, snapshot) {
        final listSemesters = snapshot.data;
        if (listSemesters?.data?.data.isEmpty ?? true) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _titleWidget("Semester"),
              SizedBox(width: 10),
              DropdownMenu<int>(
                width: sizeWidth,
                dropdownMenuEntries: const [],
                enabled: false,
                hintText: 'No data available',
              ),
            ],
          );
        }
        final semesters = listSemesters!.data!;
        selectedSemester ??= semesters.data.first.id;
        widget.bloc.updateValueSemester(selectedSemester!);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            _titleWidget("Semester"),
            SizedBox(height: 10),

            DropdownMenu<int>(
              width: sizeWidth,
              initialSelection: selectedSemester,
              leadingIcon: Icon(Icons.calendar_month),
              menuHeight: 400,
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              textStyle: AppTextStyles.caption,
              dropdownMenuEntries:
                  semesters.data
                      .map(
                        (e) => DropdownMenuEntry(
                          value: e.id!,
                          label: "${e.name!} - ${e.batch?.name ?? 'No Batch'}",
                        ),
                      )
                      .toList(),
              onSelected: (value) => setState(() => selectedSemester = value),
              hintText: "Select Semester",
            ),
          ],
        );
      },
    );
  }

  Widget _dropdownTeacher(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<TeacherEntity>>>(
      stream: widget.bloc.listTeacherStream,
      builder: (context, snapshot) {
        final listTeachers = snapshot.data;
        if (listTeachers?.data?.data.isEmpty ?? true) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _titleWidget("Teacher name"),
              SizedBox(height: 10),
              DropdownMenu<int>(
                width: sizeWidth,
                dropdownMenuEntries: const [],
                enabled: false,
                hintText: 'No data available',
              ),
            ],
          );
        }
        final teachers = listTeachers!.data!;
        selectedTeacher ??= teachers.data.first.id;
        widget.bloc.updateValueTeacher(selectedTeacher!);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleWidget("Teacher"),
            SizedBox(height: 10),
            DropdownMenu<int>(
              width: sizeWidth,
              initialSelection: selectedTeacher,
              leadingIcon: Icon(Icons.person),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              menuHeight: 400,
              textStyle: AppTextStyles.caption,
              dropdownMenuEntries:
                  teachers.data
                      .map(
                        (e) => DropdownMenuEntry(
                          value: e.id!,
                          label: e.fullName ?? e.email ?? "Unknown",
                        ),
                      )
                      .toList(),
              onSelected: (value) => setState(() => selectedTeacher = value),
              hintText: "Select Teacher",
            ),
          ],
        );
      },
    );
  }

  Widget _titleWidget(String title) {
    return Text('$title:', style: AppTextStyles.lable);
  }
}

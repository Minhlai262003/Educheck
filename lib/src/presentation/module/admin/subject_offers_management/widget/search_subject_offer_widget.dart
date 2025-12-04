import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_offers_management/subject_offers_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchSubjectOfferWidget extends StatefulWidget {
  final SubjectOffersManagementBloc bloc;
  const SearchSubjectOfferWidget({super.key, required this.bloc});

  @override
  State<SearchSubjectOfferWidget> createState() =>
      _SearchSubjectOfferWidgetWidgetWidgetState();
}

class _SearchSubjectOfferWidgetWidgetWidgetState
    extends State<SearchSubjectOfferWidget> {
  int? valueSubject;
  int? valueSemester;
  int? valueClass;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.4,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: StreamBuilder<BaseEntity<PaginatedEntity<SubjectEntity>>>(
                stream: widget.bloc.listSubjectStream,
                builder: (context, snapshot) {
                  final data = snapshot.data?.data?.data ?? [];
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: WaitingDataWidget());
                  }
                  if (data.isEmpty) {
                    return Text(
                      'No data available',
                      style: TextStyle(color: Colors.grey.shade600),
                    );
                  }

                  return StreamBuilder<int?>(
                    stream: widget.bloc.filterSubjectStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      }
                      if (snapshot.hasData) valueSubject = snapshot.data;
                      return DropdownMenu<int?>(
                        menuHeight: 300,
                        initialSelection: valueSubject,
                        leadingIcon: Icon(Icons.book),
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        textStyle: AppTextStyles.caption,
                        dropdownMenuEntries: [
                          DropdownMenuEntry(value: null, label: 'All Subjects'),
                          ...data.map(
                            (subjectEntity) => DropdownMenuEntry<int>(
                              value: subjectEntity.id!,
                              label: subjectEntity.name!,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          setState(() => valueSubject = value);
                          widget.bloc.updateFilterSubjectStream(valueSubject);
                          widget.bloc.updateFilterSubjectOffer(
                            valueSubject,
                            valueSemester,
                            valueClass,
                          );
                        },
                        hintText: "Select Subject",
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              flex: 3,
              child: StreamBuilder<BaseEntity<PaginatedEntity<SemesterEntity>>>(
                stream: widget.bloc.listSemesterStream,
                builder: (context, snapshot) {
                  final data = snapshot.data?.data?.data ?? [];
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: WaitingDataWidget());
                  }
                  if (data.isEmpty) {
                    return Text(
                      'No data available',
                      style: TextStyle(color: Colors.grey.shade600),
                    );
                  }

                  return StreamBuilder<int?>(
                    stream: widget.bloc.filterSemesterStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      }
                      if (snapshot.hasData) valueSemester = snapshot.data;
                      return DropdownMenu<int?>(
                        leadingIcon: Icon(Icons.calendar_month),
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        textStyle: AppTextStyles.caption,
                        menuHeight: 300,
                        initialSelection: valueSemester,
                        dropdownMenuEntries: [
                          DropdownMenuEntry(
                            value: null,
                            label: 'All Semesters',
                          ),
                          ...data.map(
                            (semester) => DropdownMenuEntry<int>(
                              value: semester.id!,
                              label: semester.name!,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          setState(() => valueSemester = value);
                          widget.bloc.updateFilterSemesterStream(valueSemester);
                          widget.bloc.updateFilterSubjectOffer(
                            valueSubject,
                            valueSemester,
                            valueClass,
                          );
                        },
                        hintText: "Select Semester",
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(width: 20),
            Expanded(
              flex: 3,
              child: StreamBuilder<BaseEntity<PaginatedEntity<ClassEntity>>>(
                stream: widget.bloc.listClassStream,
                builder: (context, snapshot) {
                  final data = snapshot.data?.data?.data ?? [];
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: WaitingDataWidget());
                  }
                  if (data.isEmpty) {
                    return Text(
                      'No data available',
                      style: TextStyle(color: Colors.grey.shade600),
                    );
                  }

                  return StreamBuilder<int?>(
                    stream: widget.bloc.filterClassStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      }
                      if (snapshot.hasData) valueClass = snapshot.data;
                      return DropdownMenu<int?>(
                        leadingIcon: Icon(Icons.home),
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        textStyle: AppTextStyles.caption,
                        menuHeight: 300,
                        initialSelection: valueClass,
                        dropdownMenuEntries: [
                          const DropdownMenuEntry<int?>(
                            value: null,
                            label: 'All Classes',
                          ),
                          ...data.map(
                            (classes) => DropdownMenuEntry<int?>(
                              value: classes.id!,
                              label: classes.name!,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          setState(() => valueClass = value);
                          widget.bloc.updateFilterClassStream(valueClass);
                          widget.bloc.updateFilterSubjectOffer(
                            valueSubject,
                            valueSemester,
                            valueClass,
                          );
                        },
                        hintText: "Select Class",
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

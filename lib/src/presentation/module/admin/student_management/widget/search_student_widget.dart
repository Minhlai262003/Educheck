import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/student_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchStudentWidget extends StatefulWidget {
  final StudentManagementBloc bloc;
  const SearchStudentWidget({super.key, required this.bloc});

  @override
  State<SearchStudentWidget> createState() => _SearchStudentWidgetWidgetState();
}

class _SearchStudentWidgetWidgetState extends State<SearchStudentWidget> {
  final TextEditingController _searchController = TextEditingController();

  int? valueClassroom;
  int? valueMajor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.5,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: StreamBuilder<String?>(
                stream: widget.bloc.keyWordStudentStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) _searchController.text = snapshot.data!;
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      label: Text(
                        'Search Student',
                        style: AppTextStyles.caption,
                      ),
                      hintText: 'Enter student name...',
                      prefixIcon: const Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: StreamBuilder<BaseEntity<PaginatedEntity<ClassEntity>>>(
                stream: widget.bloc.listClassStream,
                builder: (context, snapshot) {
                  final data = snapshot.data?.data?.data ?? [];
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: WaitingDataWidget());
                  }
                  if (data.isEmpty) {
                    return Text(
                      'No classes available',
                      style: TextStyle(color: Colors.grey.shade600),
                    );
                  }
                  return StreamBuilder<int?>(
                    stream: widget.bloc.filterClassStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      }
                      if (snapshot.hasData) valueClassroom = snapshot.data;

                      return DropdownMenu<int?>(
                        menuHeight: 300,
                        initialSelection: valueClassroom,
                        textStyle: AppTextStyles.caption,
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        leadingIcon: Icon(Icons.home),
                        dropdownMenuEntries: [
                          DropdownMenuEntry(value: null, label: 'All Classes'),
                          ...data.map(
                            (classEntity) => DropdownMenuEntry<int>(
                              value: classEntity.id!,
                              label: classEntity.name!,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          setState(() => valueClassroom = value);
                          widget.bloc.updateFilterClassStream(valueClassroom);
                          widget.bloc.updateFilterStudent(
                            valueMajor,
                            valueClassroom,
                          );
                        },
                        hintText: "Select Class",
                      );
                    },
                  );
                },
              ),
            ),
            Expanded(
              flex: 2,
              child: StreamBuilder<BaseEntity<PaginatedEntity<MajorEntity>>>(
                stream: widget.bloc.listMajorStream,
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
                    stream: widget.bloc.filterMajorStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      }
                      if (snapshot.hasData) valueMajor = snapshot.data;

                      return DropdownMenu<int?>(
                        textStyle: AppTextStyles.caption,
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        leadingIcon: Icon(Icons.school),
                        menuHeight: 300,
                        initialSelection: valueMajor,
                        dropdownMenuEntries: [
                          const DropdownMenuEntry<int?>(
                            value: null,
                            label: 'All Majors',
                          ),
                          ...data.map(
                            (major) => DropdownMenuEntry<int?>(
                              value: major.id!,
                              label: major.name!,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          setState(() => valueMajor = value);
                          widget.bloc.updateFilterMajorStream(valueMajor);
                          widget.bloc.updateFilterStudent(
                            valueMajor,
                            valueClassroom,
                          );
                        },
                        hintText: "Select Major",
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  widget.bloc.updateKeywordStudent(
                    _searchController.text.trim(),
                  );
                  widget.bloc.updateKeyWordStudentStream(
                    _searchController.text.trim(),
                  );
                },
                icon: const Icon(Icons.search, color: AppColors.card),
                label: const Text("Search", style: AppTextStyles.button),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

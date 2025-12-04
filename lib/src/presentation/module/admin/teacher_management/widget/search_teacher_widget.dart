import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/teacher_management/teacher_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchTeacherWidget extends StatefulWidget {
  final TeacherManagementBloc bloc;
  const SearchTeacherWidget({super.key, required this.bloc});

  @override
  State<SearchTeacherWidget> createState() => _SearchTeacherWidgetWidgetState();
}

class _SearchTeacherWidgetWidgetState extends State<SearchTeacherWidget> {
  final TextEditingController _searchController = TextEditingController();

  int? valueDepartment;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.5,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: StreamBuilder<String?>(
                stream: widget.bloc.keyWordTeacherStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    _searchController.text = snapshot.data!;
                  }
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      label: Text(
                        'Search Teacher',
                        style: AppTextStyles.caption,
                      ),
                      hintText: 'Enter teacher name...',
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
              child:
                  StreamBuilder<BaseEntity<PaginatedEntity<DepartmentEntity>>>(
                    stream: widget.bloc.listDepartmentStream,
                    builder: (context, snapshot) {
                      final listDepartment = snapshot.data;
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: WaitingDataWidget());
                      }
                      if (listDepartment?.data?.data.isEmpty ?? true) {
                        return DropdownMenu<int>(
                          dropdownMenuEntries: const [],
                          enabled: false,
                          hintText: 'No data available',
                        );
                      }

                      final departments = listDepartment!.data!;
                      return StreamBuilder<int?>(
                        stream: widget.bloc.filterDepartmentStream,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return WaitingDataWidget();
                          }
                          if (snapshot.hasData) valueDepartment = snapshot.data;

                          return DropdownMenu<int?>(
                            menuHeight: 300,
                            textStyle: AppTextStyles.caption,
                            initialSelection: valueDepartment,
                            width: 300,
                            leadingIcon: Icon(Icons.apartment),
                            inputDecorationTheme: InputDecorationTheme(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            dropdownMenuEntries: [
                              const DropdownMenuEntry<int?>(
                                value: null,
                                label: 'All Departments',
                              ),
                              ...departments.data.map((department) {
                                return DropdownMenuEntry<int?>(
                                  value: department.id!,
                                  label: department.name!,
                                );
                              }),
                            ],
                            onSelected: (valueKey) {
                              setState(() {
                                valueDepartment = valueKey;
                              });
                              widget.bloc.updateFilterDepartmentStream(
                                valueDepartment,
                              );
                              widget.bloc.updateFilterTeacher(valueDepartment);
                            },
                            hintText: 'Select Department',
                          );
                        },
                      );
                    },
                  ),
            ),
            const SizedBox(width: 12),
            Flexible(
              flex: 1,
              fit: FlexFit.tight,
              child: SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {
                    widget.bloc.updateKeywordTeacher(
                      _searchController.text.trim(),
                    );
                    widget.bloc.updateKeyWordTeacherStream(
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
            ),
          ],
        ),
      ),
    );
  }
}

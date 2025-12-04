import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/major_management/major_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchMajorWidget extends StatefulWidget {
  final MajorManagementBloc bloc;
  const SearchMajorWidget({super.key, required this.bloc});

  @override
  State<SearchMajorWidget> createState() => _SearchMajorWidgetState();
}

class _SearchMajorWidgetState extends State<SearchMajorWidget> {
  final TextEditingController _searchController = TextEditingController();
  String? selectedDepartment;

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
                stream: widget.bloc.keyWordMajorStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) _searchController.text = snapshot.data!;
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      label: Text('Search Major', style: AppTextStyles.caption),
                      hintText: 'Enter major name...',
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
                            initialSelection: valueDepartment,
                            leadingIcon: Icon(Icons.apartment),
                            textStyle: AppTextStyles.caption,
                            inputDecorationTheme: InputDecorationTheme(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            width: 300,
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
                              widget.bloc.updateFilterMajor(valueDepartment);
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
                    widget.bloc.updateKeywordMajor(
                      _searchController.text.trim(),
                    );
                    widget.bloc.updateKeyWordMajorStream(
                      _searchController.text.trim(),
                    );
                  },
                  icon: const Icon(Icons.search, color: AppColors.textPrimary),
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

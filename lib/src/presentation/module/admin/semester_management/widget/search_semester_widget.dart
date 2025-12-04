import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/semester_management/semester_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchSemesterWidget extends StatefulWidget {
  final SemesterManagementBloc bloc;
  const SearchSemesterWidget({super.key, required this.bloc});

  @override
  State<SearchSemesterWidget> createState() =>
      _SearchSemesterWidgetWidgetWidgetWidgetState();
}

class _SearchSemesterWidgetWidgetWidgetWidgetState
    extends State<SearchSemesterWidget> {
  final TextEditingController _searchController = TextEditingController();

  int? valueBatch;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.45,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: StreamBuilder<String?>(
                stream: widget.bloc.keyWordSemesterStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) _searchController.text = snapshot.data!;
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      label: Text(
                        "Search Semester",
                        style: AppTextStyles.caption,
                      ),
                      hintText: 'Enter semester name...',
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
              child: StreamBuilder<BaseEntity<PaginatedEntity<BatchEntity>>>(
                stream: widget.bloc.listBatchesStream,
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
                    stream: widget.bloc.filterBatchStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      }
                      if (snapshot.hasData) valueBatch = snapshot.data;
                      return DropdownMenu<int?>(
                        menuHeight: 300,
                        initialSelection: valueBatch,
                        leadingIcon: Icon(Icons.people),
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        textStyle: AppTextStyles.caption,
                        dropdownMenuEntries: [
                          DropdownMenuEntry(value: null, label: 'All Batches'),
                          ...data.map(
                            (classEntity) => DropdownMenuEntry<int>(
                              value: classEntity.id!,
                              label: classEntity.name!,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          setState(() => valueBatch = value);
                          widget.bloc.updateFilterBatchStream(valueBatch);
                          widget.bloc.updateFilterSemester(valueBatch);
                        },
                        hintText: "Select Batch",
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
                  widget.bloc.updateKeywordSemester(
                    _searchController.text.trim(),
                  );
                  widget.bloc.updateKeyWordSemesterStream(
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

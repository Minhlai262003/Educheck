import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/class_management/class_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchClassWidget extends StatefulWidget {
  final ClassManagementBloc bloc;
  const SearchClassWidget({super.key, required this.bloc});

  @override
  State<SearchClassWidget> createState() =>
      _SearchClassWidgetWidgetWidgetState();
}

class _SearchClassWidgetWidgetWidgetState extends State<SearchClassWidget> {
  final TextEditingController _searchController = TextEditingController();

  int? valueBatch;
  int? valueMajor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.55,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: StreamBuilder<String?>(
                stream: widget.bloc.keyWordClassStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) _searchController.text = snapshot.data!;
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      label: Text('Search Class', style: AppTextStyles.caption),
                      hintText: 'Enter class name...',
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
                        textStyle: AppTextStyles.caption,
                        menuHeight: 300,
                        initialSelection: valueBatch,
                        leadingIcon: Icon(Icons.people),
                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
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
                          widget.bloc.updateFilterClass(valueMajor, valueBatch);
                        },
                        hintText: "Select Batch",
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
                          widget.bloc.updateFilterClass(valueMajor, valueBatch);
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
                  widget.bloc.updateKeywordClass(_searchController.text.trim());
                  widget.bloc.updateKeyWordClassStream(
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

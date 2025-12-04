import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/semester_management/semester_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateSemesterWidget extends StatefulWidget {
  final SemesterManagementBloc bloc;
  final SemesterEntity? semesterEntity;
  const CreateAndUpdateSemesterWidget({
    super.key,
    required this.bloc,
    required this.semesterEntity,
  });

  @override
  State<CreateAndUpdateSemesterWidget> createState() =>
      _CreateAndUpdateSemesterWidgetState();
}

class _CreateAndUpdateSemesterWidgetState
    extends State<CreateAndUpdateSemesterWidget> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  int? valueBatch;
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

  Widget _datePickerRow(String label, DateTime value, VoidCallback onTap) {
    return Row(
      children: [
        _titleWidget(label),
        SizedBox(width: 10),
        Text(DateFormatter.formatDateTimeVN(value)),
        IconButton(icon: Icon(Icons.calendar_month_outlined), onPressed: onTap),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    if (widget.semesterEntity != null) {
      nameController.text = widget.semesterEntity!.name!;
      valueBatch = widget.semesterEntity!.batch!.id;
      startDate = DateTime.parse(widget.semesterEntity!.startDate!);
      endDate = DateTime.parse(widget.semesterEntity!.endDate!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.semesterEntity != null
                  ? "Update Semester"
                  : "Create Semester",
              style: AppTextStyles.header,
            ),
          ),
          content: Form(
            key: _formKey,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.45,
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: LayoutBuilder(
                builder:
                    (context, constraints) => ListView(
                      shrinkWrap: true,
                      children: [
                        Text("Semester Name:", style: AppTextStyles.lable),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            hintText: 'Enter semester name...',
                            hintStyle: AppTextStyles.caption,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: Icon(Icons.people),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'The name field is required';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        _datePickerRow(
                          "Start Date",
                          startDate,
                          () => _selectDate(
                            (picked) => startDate = picked,
                            startDate,
                          ),
                        ),

                        SizedBox(height: 10),
                        _datePickerRow(
                          "End Date",
                          endDate,
                          () => _selectDate(
                            (picked) => endDate = picked,
                            endDate,
                          ),
                        ),

                        SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Batch Name:",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 10),
                            StreamBuilder<
                              BaseEntity<PaginatedEntity<BatchEntity>>
                            >(
                              stream: widget.bloc.listBatchesStream,
                              builder: (context, snapshot) {
                                final listBatches = snapshot.data;
                                if (listBatches?.data?.data.isEmpty ?? true) {
                                  return DropdownMenu<int>(
                                    dropdownMenuEntries: [],
                                    onSelected: null,
                                    hintText: 'No data available',
                                  );
                                }
                                final batches = listBatches!.data!;
                                valueBatch ??= batches.data.first.id;
                                return DropdownMenu<int>(
                                  width: constraints.maxWidth,
                                  initialSelection: valueBatch,
                                  leadingIcon: Icon(Icons.people),
                                  inputDecorationTheme: InputDecorationTheme(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  menuHeight: 400,
                                  textStyle: AppTextStyles.caption,
                                  dropdownMenuEntries:
                                      batches.data.map((batch) {
                                        return DropdownMenuEntry<int>(
                                          value: batch.id!,
                                          label: batch.name!,
                                        );
                                      }).toList(),
                                  onSelected: (valueKey) {
                                    setState(() {
                                      valueBatch = valueKey;
                                    });
                                  },
                                  hintText: 'Select Batch',
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, 'Cancel'),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          title: Center(
                            child: Text(
                              widget.semesterEntity != null
                                  ? "Are you sure you want to update this semester?"
                                  : "Are you sure you want to create this semester?",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 22,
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
                      if (widget.semesterEntity != null) {
                        final result = await widget.bloc.updateSemester(
                          widget.semesterEntity!.id!,
                          nameController.text,
                          valueBatch!,
                          startDate.toIso8601String().split('T').first,
                          endDate.toIso8601String().split('T').first,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createSemester(
                          nameController.text,
                          valueBatch!,
                          startDate.toIso8601String().split('T').first,
                          endDate.toIso8601String().split('T').first,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      }
                    }
                  });
                }
              },
              child: Text(widget.semesterEntity != null ? "Update" : 'Create'),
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

  Widget _titleWidget(String title) {
    return Text('$title:', style: AppTextStyles.lable);
  }
}

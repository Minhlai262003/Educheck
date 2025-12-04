import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/class_management/class_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateClassWidget extends StatefulWidget {
  final ClassManagementBloc bloc;
  final ClassEntity? classEntity;
  const CreateAndUpdateClassWidget({
    super.key,
    required this.bloc,
    required this.classEntity,
  });

  @override
  State<CreateAndUpdateClassWidget> createState() =>
      _CreateAndUpdateClassWidgetState();
}

class _CreateAndUpdateClassWidgetState
    extends State<CreateAndUpdateClassWidget> {
  final TextEditingController nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int? selectedMajor;
  int? selectedBatch;

  @override
  void initState() {
    super.initState();
    if (widget.classEntity != null) {
      nameController.text = widget.classEntity!.name!;

      selectedMajor = widget.classEntity!.major!.id;
      selectedBatch = widget.classEntity!.batch!.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.classEntity != null ? "Update Class" : "Create Class",
              style: AppTextStyles.header,
            ),
          ),
          content: Form(
            key: _formKey,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.5,
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: LayoutBuilder(
                builder:
                    (context, constraints) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Class Name:", style: AppTextStyles.lable),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            hintText: 'Enter class name...',
                            hintStyle: AppTextStyles.caption,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: Icon(Icons.home),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'The name field is required';
                            }
                            final regex = RegExp(r"^[a-zA-Z0-9\s]+$");
                            if (!regex.hasMatch(value)) {
                              return 'No special characters or emoji allowed';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Major Name:",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 10),
                            StreamBuilder<
                              BaseEntity<PaginatedEntity<MajorEntity>>
                            >(
                              stream: widget.bloc.listMajorStream,
                              builder: (context, snapshot) {
                                final listMajor = snapshot.data;

                                if (listMajor?.data?.data.isEmpty ?? true) {
                                  return DropdownMenu<int>(
                                    dropdownMenuEntries: const [],
                                    enabled: false,
                                    hintText: 'No data available',
                                  );
                                }

                                final majors = listMajor!.data!;
                                selectedMajor ??= majors.data.first.id;
                                widget.bloc.updateValueMajor(selectedMajor!);
                                return DropdownMenu<int>(
                                  initialSelection: selectedMajor,
                                  width: constraints.maxWidth,
                                  menuHeight: 300,
                                  leadingIcon: Icon(Icons.school),
                                  inputDecorationTheme: InputDecorationTheme(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  dropdownMenuEntries:
                                      majors.data.map((major) {
                                        return DropdownMenuEntry<int>(
                                          value: major.id!,
                                          label: major.name!,
                                        );
                                      }).toList(),
                                  onSelected: (valueKey) {
                                    setState(() {
                                      selectedMajor = valueKey;
                                    });
                                    widget.bloc.updateValueMajor(
                                      valueKey!,
                                    ); // Ensure the bloc is updated
                                  },
                                  hintText: 'Select Major',
                                );
                              },
                            ),
                          ],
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
                                final listBatch = snapshot.data;
                                if (listBatch?.data?.data.isEmpty ?? true) {
                                  return DropdownMenu<int>(
                                    dropdownMenuEntries: const [],
                                    enabled: false,
                                    hintText: 'No data available',
                                  );
                                }

                                final batches = listBatch!.data!;
                                selectedBatch ??= batches.data.first.id;
                                widget.bloc.updateValueBatch(selectedBatch!);
                                return DropdownMenu<int>(
                                  initialSelection: selectedBatch,
                                  width: constraints.maxWidth,
                                  inputDecorationTheme: InputDecorationTheme(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  leadingIcon: Icon(Icons.people),
                                  menuHeight: 300,
                                  dropdownMenuEntries:
                                      batches.data.map((batch) {
                                        return DropdownMenuEntry<int>(
                                          value: batch.id!,
                                          label: batch.name!,
                                        );
                                      }).toList(),
                                  onSelected: (valueKey) {
                                    setState(() {
                                      selectedBatch = valueKey;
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
                              widget.classEntity != null
                                  ? "Are you sure you want to update this class?"
                                  : "Are you sure you want to create a new class?",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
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
                      if (widget.classEntity != null) {
                        final result = await widget.bloc.updateClass(
                          widget.classEntity!.id!,
                          nameController.text,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createClass(
                          nameController.text,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      }
                    }
                  });
                }
              },
              child: Text(widget.classEntity != null ? 'Update' : 'Create'),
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
}

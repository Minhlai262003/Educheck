import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_management/subject_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateSubjectWidget extends StatefulWidget {
  final SubjectManagementBloc bloc;
  final SubjectEntity? subject;

  const CreateAndUpdateSubjectWidget({
    super.key,
    required this.bloc,
    required this.subject,
  });

  @override
  State<CreateAndUpdateSubjectWidget> createState() =>
      _CreateAndUpdateSubjectWidgetState();
}

class _CreateAndUpdateSubjectWidgetState
    extends State<CreateAndUpdateSubjectWidget> {
  TextEditingController nameSubjectController = TextEditingController();
  TextEditingController creditSubjectController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int? valueMajor;

  @override
  void initState() {
    super.initState();

    if (widget.subject != null) {
      nameSubjectController.text = widget.subject!.name!;
      creditSubjectController.text = widget.subject!.credit.toString();

      valueMajor = widget.subject!.major!.id!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.subject != null ? "Update Subject" : "Create Subject",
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
                        Text("Subject Name:", style: AppTextStyles.lable),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: nameSubjectController,
                          decoration: InputDecoration(
                            hintText: 'Enter subject name...',
                            hintStyle: AppTextStyles.caption,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: Icon(Icons.book),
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
                        SizedBox(height: 30),
                        Text("Credit:", style: AppTextStyles.lable),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: creditSubjectController,
                          decoration: InputDecoration(
                            hintText: 'Enter credit...',
                            hintStyle: AppTextStyles.caption,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: Icon(Icons.menu_book),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a credit number';
                            }
                            if (int.tryParse(value) == null) {
                              return 'Please enter a valid integer';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 30),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Major Name:", style: AppTextStyles.lable),
                            SizedBox(height: 10),
                            StreamBuilder<
                              BaseEntity<PaginatedEntity<MajorEntity>>
                            >(
                              stream: widget.bloc.listMajorStream,
                              builder: (context, snapshot) {
                                final listSubject = snapshot.data;
                                if (listSubject?.data?.data.isEmpty ?? true) {
                                  return DropdownMenu<int>(
                                    dropdownMenuEntries: const [],
                                    enabled: false,
                                    hintText: 'No data available',
                                  );
                                }

                                final subjects = listSubject!.data!;
                                valueMajor ??= subjects.data.first.id;
                                widget.bloc.updateValueMajor(valueMajor!);
                                return DropdownMenu<int>(
                                  menuHeight: 400,
                                  leadingIcon: Icon(Icons.school),
                                  inputDecorationTheme: InputDecorationTheme(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  initialSelection: valueMajor,
                                  width: constraints.maxWidth,
                                  dropdownMenuEntries:
                                      subjects.data.map((Subject) {
                                        return DropdownMenuEntry<int>(
                                          value: Subject.id!,
                                          label: Subject.name!,
                                        );
                                      }).toList(),
                                  onSelected: (valueKey) {
                                    setState(() {
                                      valueMajor = valueKey;
                                    });
                                  },
                                  hintText: 'Select Subject',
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
                              widget.subject != null
                                  ? "Are you sure you want to update this subject?"
                                  : "Are you sure you want to create a new subject?",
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
                      if (widget.subject != null) {
                        final result = await widget.bloc.updateSubject(
                          widget.subject!.id!,
                          nameSubjectController.text,
                          int.parse(creditSubjectController.text),
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createSubject(
                          nameSubjectController.text,
                          int.parse(creditSubjectController.text),
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      }
                    }
                  });
                }
              },
              child: Text(widget.subject != null ? "Update" : 'Create'),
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

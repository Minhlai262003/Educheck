import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/major_management/major_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateMajorWidget extends StatefulWidget {
  final MajorManagementBloc bloc;
  final MajorEntity? major;
  const CreateAndUpdateMajorWidget({
    super.key,
    required this.bloc,
    required this.major,
  });

  @override
  State<CreateAndUpdateMajorWidget> createState() =>
      _CreateAndUpdateMajorWidgetState();
}

class _CreateAndUpdateMajorWidgetState
    extends State<CreateAndUpdateMajorWidget> {
  TextEditingController controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int? valueDepartment;

  @override
  void initState() {
    super.initState();
    if (widget.major != null) {
      controller.text = widget.major!.name!;

      valueDepartment = widget.major!.department!.id!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.major != null ? "Update Major" : "Create Major",
              style: AppTextStyles.header,
            ),
          ),
          content: Form(
            key: _formKey,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.3,
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: LayoutBuilder(
                builder:
                    (context, constraints) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Major Name:", style: AppTextStyles.lable),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: controller,
                          decoration: InputDecoration(
                            hintText: 'Enter major name...',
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
                            if (value == null || value.trim().isEmpty) {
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
                        Text("Department Name:", style: AppTextStyles.lable),
                        SizedBox(height: 10),
                        SizedBox(width: 10),
                        StreamBuilder<
                          BaseEntity<PaginatedEntity<DepartmentEntity>>
                        >(
                          stream: widget.bloc.listDepartmentStream,
                          builder: (context, snapshot) {
                            final listDepartment = snapshot.data;
                            if (listDepartment?.data?.data.isEmpty ?? true) {
                              return DropdownMenu<int>(
                                dropdownMenuEntries: const [],
                                enabled: false,
                                hintText: 'No data available',
                              );
                            }

                            final departments = listDepartment!.data!;
                            valueDepartment ??= departments.data.first.id;
                            widget.bloc.updateValueDepartment(valueDepartment!);
                            return DropdownMenu<int>(
                              menuHeight: 300,
                              textStyle: AppTextStyles.caption,
                              initialSelection: valueDepartment,
                              width: constraints.maxWidth,
                              leadingIcon: Icon(Icons.apartment),
                              inputDecorationTheme: InputDecorationTheme(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              dropdownMenuEntries:
                                  departments.data.map((department) {
                                    return DropdownMenuEntry<int>(
                                      value: department.id!,
                                      label: department.name!,
                                    );
                                  }).toList(),
                              onSelected: (valueKey) {
                                setState(() {
                                  valueDepartment = valueKey;
                                });
                              },
                              hintText: 'Select Department',
                            );
                          },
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
                              widget.major != null
                                  ? "Are you sure you want to update this major?"
                                  : "Are you sure you want to create a new major?",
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
                      if (widget.major != null) {
                        final result = await widget.bloc.updateMajor(
                          widget.major!.id!,
                          controller.text,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createMajor(
                          controller.text,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      }
                    }
                  });
                }
              },
              child: Text(widget.major != null ? 'Update' : 'Create'),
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

import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/department_management/department_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateDepartmentPageWidget extends StatefulWidget {
  final DepartmentManagementBloc bloc;
  final DepartmentEntity? department;
  const CreateAndUpdateDepartmentPageWidget({
    super.key,
    required this.bloc,
    required this.department,
  });

  @override
  State<CreateAndUpdateDepartmentPageWidget> createState() =>
      _CreateAndUpdateDepartmentPageWidgetState();
}

class _CreateAndUpdateDepartmentPageWidgetState
    extends State<CreateAndUpdateDepartmentPageWidget> {
  TextEditingController controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.department != null) {
      controller.text = widget.department!.name!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.department != null
                  ? "Update Department"
                  : "Create Department",
              style: AppTextStyles.header,
            ),
          ),
          content: Form(
            key: _formKey,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.3,
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Department Name:", style: AppTextStyles.lable),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Enter department name...',
                      hintStyle: AppTextStyles.caption,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: Icon(Icons.apartment),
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
                ],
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
                              widget.department != null
                                  ? "Are you sure you want to update this Department?"
                                  : "Are you sure you want to create a new Department?",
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
                      if (widget.department != null) {
                        final result = await widget.bloc.updateDepartment(
                          widget.department!.id!,
                          controller.text,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createDepartment(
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
              child: Text(widget.department != null ? 'Update' : 'Create'),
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

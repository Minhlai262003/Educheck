import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/ui_helpers/dialog_helper.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/batch_management/batch_management_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class CreateAndUpdateBatchWidget extends StatefulWidget {
  final BatchManagementBloc bloc;
  final BatchEntity? batch;
  const CreateAndUpdateBatchWidget({
    super.key,
    required this.bloc,
    required this.batch,
  });

  @override
  State<CreateAndUpdateBatchWidget> createState() =>
      _CreateAndUpdateBatchWidgetState();
}

class _CreateAndUpdateBatchWidgetState
    extends State<CreateAndUpdateBatchWidget> {
  TextEditingController controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    if (widget.batch != null) {
      controller.text = widget.batch!.name!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.batch != null ? "Update Batch" : "Create Batch",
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
                  Text("Batch Name:", style: AppTextStyles.lable),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Enter batch name...',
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
                          title: SizedBox(
                            height: 70,
                            width: 600,
                            child: Center(
                              child: Text(
                                widget.batch != null
                                    ? "Are you sure you want to update this batch?"
                                    : "Are you sure you want to create a new batch?",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 25,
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
                              onPressed: () => Navigator.pop(context, 'OK'),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                  ).then((value) async {
                    if (value == "OK") {
                      if (widget.batch != null) {
                        final result = await widget.bloc.updateBatch(
                          widget.batch!.id!,
                          controller.text,
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createBatch(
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
              child: Text(widget.batch != null ? 'Update' : 'Create'),
            ),
          ],
        ),
        StreamBuilder<String?>(
          stream: widget.bloc.notificationStream,
          builder: (context, snapshot) {
            if (snapshot.hasData && snapshot.data!.isNotEmpty) {
              SchedulerBinding.instance.addPostFrameCallback((_) {
                DialogHelper.showNotification(snapshot.data);
                widget.bloc.cleanNotificationStream();
              });
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}

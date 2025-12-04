import 'dart:typed_data';

import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/student_management_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/widget/file_selector_widget.dart';
import 'package:flutter/material.dart';

class ImportListStudentsWidget extends StatefulWidget {
  final StudentManagementBloc bloc;
  const ImportListStudentsWidget({super.key, required this.bloc});

  @override
  State<ImportListStudentsWidget> createState() =>
      _ImportListStudentsWidgetState();
}

class _ImportListStudentsWidgetState extends State<ImportListStudentsWidget> {
  Uint8List? _bytes;
  String? _fileName;
  String? _mimeType;
  String? message;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text('Import list students', style: AppTextStyles.header),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FileSelector(
                onSelected: (name, bytes, mime) {
                  _fileName = name;
                  _bytes = bytes;
                  _mimeType = mime;
                },
              ),
              message != null
                  ? Text(message!, style: TextStyle(color: AppColors.danger))
                  : SizedBox.shrink(),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                if (_bytes != null && _fileName != null && _mimeType != null) {
                  message = null;
                  final result = await widget.bloc.importFileListStudents(
                    _bytes!,
                    _fileName!,
                    _mimeType!,
                  );
                  if (result.success == true) {
                    Navigator.pop(context, true);
                  }
                } else {
                  setState(() {});
                  message = 'Please submit your file!';
                }
              },
              child: Text('Import'),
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

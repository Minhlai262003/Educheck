import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer_details/subject_offer_details_bloc.dart';
import 'package:flutter/material.dart';

class EditPointWidget extends StatefulWidget {
  final int subjectOfferID;
  final int studentID;
  final SubjectOfferDetailsBloc bloc;
  final double? attendance;
  final double? checkPoint;
  final double? finalExam;
  const EditPointWidget({
    super.key,
    required this.subjectOfferID,
    required this.studentID,
    required this.bloc,
    this.attendance,
    this.checkPoint,
    this.finalExam,
  });

  @override
  State<EditPointWidget> createState() => _EditPointWidgetState();
}

class _EditPointWidgetState extends State<EditPointWidget> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController attendanceController = TextEditingController();
  TextEditingController checkPointController = TextEditingController();
  TextEditingController finalExamController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.attendance != null) {
      attendanceController.text = widget.attendance.toString();
    }
    if (widget.checkPoint != null) {
      checkPointController.text = widget.checkPoint.toString();
    }
    if (widget.finalExam != null) {
      finalExamController.text = widget.finalExam.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text('Student Grading', style: AppTextStyles.header),
          ),
          content: Form(
            key: _formKey,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.4,
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Attendance point:", style: AppTextStyles.lable),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: attendanceController,
                      decoration: InputDecoration(
                        hintText: 'Enter attendance point...',
                        hintStyle: AppTextStyles.caption,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: Icon(Icons.event_available),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return null;
                        }

                        final number = int.tryParse(value);
                        if (number == null || number < 0 || number > 10) {
                          return "Score must be between 0 and 10";
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    Text("Check point:", style: AppTextStyles.lable),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: checkPointController,
                      decoration: InputDecoration(
                        hintText: 'Enter check point...',
                        hintStyle: AppTextStyles.caption,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: Icon(Icons.check_circle_outline),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return null;
                        }

                        final number = int.tryParse(value);
                        if (number == null || number < 0 || number > 10) {
                          return "Score must be between 0 and 10";
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 20),

                    Text("Final exam point:", style: AppTextStyles.lable),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: finalExamController,
                      decoration: InputDecoration(
                        hintText: 'Enter final exam point...',
                        hintStyle: AppTextStyles.caption,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: Icon(Icons.assignment),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return null;
                        }

                        final number = int.tryParse(value);
                        if (number == null || number < 0 || number > 10) {
                          return "Score must be between 0 and 10";
                        }

                        return null;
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
                              "Are you sure you want to save these scores?",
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
                      final result = await widget.bloc.updateStudentGrade(
                        widget.subjectOfferID,
                        widget.studentID,
                        attendanceController.text.isEmpty
                            ? null
                            : double.parse(attendanceController.text),
                        checkPointController.text.isEmpty
                            ? null
                            : double.parse(checkPointController.text),
                        finalExamController.text.isEmpty
                            ? null
                            : double.parse(finalExamController.text),
                      );
                      if (result.success == true) {
                        Navigator.pop(context, true);
                      }
                    }
                  });
                }
              },
              child: Text('OK'),
            ),
          ],
        ),
        NotificationListenerWidget(
          notificationStream: widget.bloc.notificationStream,
          onNotificationShown: widget.bloc.cleanNotification,
        ),
      ],
    );
  }
}

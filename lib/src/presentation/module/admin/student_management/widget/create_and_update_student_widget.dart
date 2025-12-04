import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/student_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/student_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateStudentWidget extends StatefulWidget {
  final StudentManagementBloc bloc;
  final StudentEntity? student;
  const CreateAndUpdateStudentWidget({
    super.key,
    required this.bloc,
    required this.student,
  });

  @override
  State<CreateAndUpdateStudentWidget> createState() =>
      _CreateAndUpdateStudentWidgetState();
}

class _CreateAndUpdateStudentWidgetState
    extends State<CreateAndUpdateStudentWidget> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final phoneNumberController = TextEditingController();

  int? valueMajor;
  int? valueClassroom;
  String gender = 'Male';

  DateTime birthDate = DateTime.now();
  DateTime enrollmentDate = DateTime.now();
  DateTime graduationDate = DateTime.now();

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

    if (widget.student != null) {
      firstNameController.text = widget.student!.firstName;
      lastNameController.text = widget.student!.lastName;
      emailController.text = widget.student?.email ?? "";
      addressController.text = widget.student?.address ?? "";
      phoneNumberController.text = widget.student!.phoneNumber!;

      valueMajor = widget.student!.major!.id!;
      gender = widget.student!.gender == 0 ? 'Male' : 'Female';
      valueClassroom = widget.student!.classroom!.id!;
      birthDate = DateTime.parse(widget.student!.dateOfBirth);
      enrollmentDate = DateTime.parse(widget.student!.enrollmentDate);
      graduationDate = DateTime.parse(widget.student!.graduationDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.student != null ? "Update Student" : "Create Student",
              style: AppTextStyles.header,
            ),
          ),
          content: Form(
            key: _formKey,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.8,
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: LayoutBuilder(
                builder:
                    (context, constraints) => ListView(
                      children: [
                        _rowFields([
                          _labeledTextField(
                            "First name",
                            firstNameController,
                            300,
                          ),
                          _labeledTextField(
                            "Last name",
                            lastNameController,
                            300,
                          ),
                        ]),
                        SizedBox(height: 20),
                        _labeledTextFieldEmail("Email", emailController, null),
                        SizedBox(height: 20),
                        _dropdownField(
                          "Gender",
                          ['Male', 'Female'],
                          (value) {
                            setState(() => gender = value);
                          },
                          gender,
                          constraints.maxWidth,
                        ),
                        SizedBox(height: 20),
                        _datePickerRow(
                          "Birth date",
                          birthDate,
                          () => _selectDate((d) => birthDate = d, birthDate),
                        ),
                        SizedBox(height: 20),
                        _labeledTextFieldAddress(
                          "Address",
                          addressController,
                          null,
                        ),
                        SizedBox(height: 20),
                        _labeledTextFieldPhone(
                          "Phone number",
                          phoneNumberController,
                          null,
                        ),
                        SizedBox(height: 20),
                        _datePickerRow(
                          "Enrollment date",
                          enrollmentDate,
                          () => _selectDate(
                            (d) => enrollmentDate = d,
                            enrollmentDate,
                          ),
                        ),
                        SizedBox(height: 20),
                        _datePickerRow(
                          "Graduation date",
                          graduationDate,
                          () => _selectDate(
                            (d) => graduationDate = d,
                            graduationDate,
                          ),
                        ),
                        SizedBox(height: 20),
                        _dropdownMajor(constraints.maxWidth),
                        SizedBox(height: 20),
                        _dropdownClassRoom(constraints.maxWidth),
                      ],
                    ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  showDialog(
                    context: context,
                    builder:
                        (_) => AlertDialog(
                          title: Text(
                            widget.student != null
                                ? "Are you sure you want to update this student?"
                                : "Are you sure you want to create a new student?",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 25, color: Colors.black),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'OK'),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                  ).then((value) async {
                    if (value == 'OK') {
                      if (widget.student != null) {
                        final result = await widget.bloc.updateStudent(
                          StudentEntity(
                            id: widget.student!.id!,
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            fullName:
                                '${lastNameController.text} ${firstNameController.text}',
                            email: emailController.text,
                            gender: gender == "Male" ? 0 : 1,
                            dateOfBirth: DateFormatter.formatDate(birthDate),
                            address: addressController.text,
                            phoneNumber: phoneNumberController.text,

                            enrollmentDate: DateFormatter.formatDate(
                              enrollmentDate,
                            ),
                            graduationDate: DateFormatter.formatDate(
                              graduationDate,
                            ),
                            status: 0,
                            major: null,
                            classroom: null,
                            createdAt: null,
                            updatedAt: null,
                          ),
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      } else {
                        final result = await widget.bloc.createStudent(
                          StudentEntity(
                            id: -1,
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            fullName:
                                '${lastNameController.text} ${firstNameController.text}',
                            email: emailController.text,
                            gender: gender == "Male" ? 0 : 1,
                            dateOfBirth: DateFormatter.formatDate(birthDate),
                            address: addressController.text,
                            phoneNumber: phoneNumberController.text,

                            enrollmentDate: DateFormatter.formatDate(
                              enrollmentDate,
                            ),
                            graduationDate: DateFormatter.formatDate(
                              graduationDate,
                            ),
                            status: 0,
                            major: null,
                            createdAt: null,
                            classroom: null,
                            updatedAt: null,
                          ),
                        );
                        if (result.success == true) {
                          Navigator.pop(context, true);
                        }
                      }
                    }
                  });
                }
              },
              child: Text(widget.student != null ? "Update" : "Create"),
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

  Widget _rowFields(List<Widget> fields) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: fields.map((e) => Expanded(child: e)).toList(),
    );
  }

  Widget _labeledTextField(
    String label,
    TextEditingController controller,
    double? sizeWidth,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleWidget(label),
        SizedBox(height: 10),
        SizedBox(
          width: sizeWidth,
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter ${label.toLowerCase()}...',
              hintStyle: AppTextStyles.caption,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: Icon(Icons.person),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "This field is required";
              }
              final hasNumber = RegExp(r'\d').hasMatch(value);
              if (hasNumber) {
                return "Name must not contain numbers";
              }
              final hasSpecialChar = RegExp(r'[^a-zA-Z\s]').hasMatch(value);
              if (hasSpecialChar) {
                return "Name must not contain special characters";
              }

              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _labeledTextFieldEmail(
    String label,
    TextEditingController controller,
    double? sizeWidth,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleWidget(label),
        SizedBox(height: 10),
        SizedBox(
          width: sizeWidth,
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter email...',
              hintStyle: AppTextStyles.caption,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: Icon(Icons.email),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "This field is required";
              }
              final trimmedValue = value.trim();
              if (trimmedValue.contains(' ')) {
                return "Email must not contain spaces";
              }
              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
              if (!emailRegex.hasMatch(trimmedValue)) {
                return 'Please enter a valid email address';
              }

              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _labeledTextFieldAddress(
    String label,
    TextEditingController controller,
    double? sizeWidth,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleWidget(label),
        SizedBox(height: 10),
        SizedBox(
          width: sizeWidth,
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter address...',
              hintStyle: AppTextStyles.caption,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: Icon(Icons.place),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "This field is required";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _labeledTextFieldPhone(
    String label,
    TextEditingController controller,
    double? sizeWidth,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleWidget(label),
        SizedBox(height: 10),
        SizedBox(
          width: sizeWidth,
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter phone number...',
              hintStyle: AppTextStyles.caption,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: Icon(Icons.phone),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "This field is required";
              }

              final number = int.tryParse(value);
              if (number == null) {
                return "Phone number must be numeric";
              } else if (number < 0) {
                return "Phone number must be positive";
              }

              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _dropdownField(
    String label,
    List<String> items,
    Function(String) onChanged,
    String? selectedValue,
    double sizeWidth,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleWidget(label),
        SizedBox(height: 10),
        DropdownMenu<String>(
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          initialSelection: selectedValue,
          leadingIcon: Icon(Icons.transgender),
          width: sizeWidth,
          dropdownMenuEntries:
              items.map((e) => DropdownMenuEntry(value: e, label: e)).toList(),
          onSelected: (value) => onChanged(value!),
        ),
      ],
    );
  }

  Widget _dropdownMajor(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<MajorEntity>>>(
      stream: widget.bloc.listMajorStream,
      builder: (context, snapshot) {
        final data = snapshot.data?.data?.data ?? [];
        if (data.isEmpty) {
          return _titleWithHint("Major name", "No majors available");
        }

        valueMajor ??= data.first.id;
        widget.bloc.updateValueMajor(valueMajor!);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleWidget("Major name"),
            SizedBox(height: 10),
            DropdownMenu<int>(
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              width: sizeWidth,
              menuHeight: 300,
              leadingIcon: Icon(Icons.school),
              initialSelection: valueMajor,

              dropdownMenuEntries:
                  data
                      .map(
                        (e) => DropdownMenuEntry(value: e.id!, label: e.name!),
                      )
                      .toList(),
              onSelected: (value) {
                setState(() => valueMajor = value);
                widget.bloc.updateValueMajor(value!);
              },
              hintText: "Select Major",
            ),
          ],
        );
      },
    );
  }

  Widget _dropdownClassRoom(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<ClassEntity>>>(
      stream: widget.bloc.listClassStream,
      builder: (context, snapshot) {
        final data = snapshot.data?.data?.data ?? [];
        if (data.isEmpty) {
          return _titleWithHint("Class name", "No batches available");
        }

        valueClassroom ??= data.first.id;
        widget.bloc.updateValueClassroom(valueClassroom!);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleWidget("Class name"),
            SizedBox(height: 10),
            DropdownMenu<int>(
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              menuHeight: 300,
              initialSelection: valueClassroom,
              width: sizeWidth,
              leadingIcon: Icon(Icons.home),
              dropdownMenuEntries:
                  data
                      .map(
                        (e) => DropdownMenuEntry(
                          value: e.id!,
                          label: e.name ?? "",
                        ),
                      )
                      .toList(),
              onSelected: (value) {
                setState(() => valueClassroom = value);
                widget.bloc.updateValueClassroom(value!);
              },
              hintText: "Select Class",
            ),
          ],
        );
      },
    );
  }

  // Widget _dropdownBatch() {
  //   return StreamBuilder<BaseEntity<PaginatedEntity<BatchEntity>>>(
  //     stream: widget.bloc.listBatchStream,
  //     builder: (context, snapshot) {
  //       final data = snapshot.data?.data?.data ?? [];
  //       if (data.isEmpty) {
  //         return _titleWithHint("Batch name", "No batches available");
  //       }

  //       valueBatch ??= data.first.id;
  //       widget.bloc.updateValueBatch(valueBatch!);

  //       return Row(
  //         children: [
  //           _titleWidget("Batch name"),
  //           SizedBox(width: 10),
  //           DropdownMenu<int>(
  //             initialSelection: valueBatch,
  //             dropdownMenuEntries:
  //                 data
  //                     .map(
  //                       (e) => DropdownMenuEntry(
  //                         value: e.id!,
  //                         label: e.name ?? "",
  //                       ),
  //                     )
  //                     .toList(),
  //             onSelected: (value) {
  //               setState(() => valueBatch = value);
  //               widget.bloc.updateValueBatch(value!);
  //             },
  //             hintText: "Select Batch",
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  Widget _titleWithHint(String title, String hint) {
    return Row(
      children: [
        _titleWidget(title),
        SizedBox(width: 10),
        Text(hint, style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _titleWidget(String title) {
    return Text('$title:', style: TextStyle(fontSize: 18, color: Colors.black));
  }
}

import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/teacher_management/teacher_management_bloc.dart';
import 'package:flutter/material.dart';

class CreateAndUpdateTeacherPageWidget extends StatefulWidget {
  final TeacherManagementBloc bloc;
  final TeacherEntity? teacher;
  const CreateAndUpdateTeacherPageWidget({
    super.key,
    required this.bloc,
    required this.teacher,
  });

  @override
  State<CreateAndUpdateTeacherPageWidget> createState() =>
      _CreateAndUpdateTeacherPageWidgetState();
}

class _CreateAndUpdateTeacherPageWidgetState
    extends State<CreateAndUpdateTeacherPageWidget> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final phoneNumberController = TextEditingController();

  int? valueDepartment;
  String gender = "Male";

  DateTime birthDate = DateTime.now();
  DateTime startWorking = DateTime.now();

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
    if (widget.teacher != null) {
      firstNameController.text = widget.teacher!.firstName!;
      lastNameController.text = widget.teacher!.lastName!;
      emailController.text = widget.teacher!.email!;
      addressController.text = widget.teacher?.address ?? "";
      phoneNumberController.text = widget.teacher!.phoneNumber!;
      valueDepartment = widget.teacher!.department?.id;
      gender = widget.teacher!.gender == 0 ? "Male" : "Female";
      birthDate = DateTime.parse(widget.teacher!.dateOfBirth!);
      startWorking = DateTime.parse(widget.teacher!.startWorkingDate!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              widget.teacher != null ? "Update Teacher" : "Create Teacher",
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
                          "Start working date",
                          startWorking,
                          () => _selectDate(
                            (d) => startWorking = d,
                            startWorking,
                          ),
                        ),
                        SizedBox(height: 20),
                        _dropdownDepartment(constraints.maxWidth),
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
                            widget.teacher != null
                                ? "Are you sure you want to Update this teacher?"
                                : "Are you sure you want to create a new teacher?",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 25, color: Colors.black),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () async {
                                Navigator.pop(context);

                                if (widget.teacher == null) {
                                  final result = await widget.bloc.createteacher(
                                    TeacherEntity(
                                      id: null,
                                      firstName: firstNameController.text,
                                      lastName: lastNameController.text,
                                      fullName:
                                          '${lastNameController.text} ${firstNameController.text}',
                                      email: emailController.text,
                                      gender: gender == "Male" ? 0 : 1,
                                      dateOfBirth: DateFormatter.formatDate(
                                        birthDate,
                                      ),
                                      address: addressController.text,
                                      phoneNumber: phoneNumberController.text,
                                      startWorkingDate:
                                          DateFormatter.formatDate(
                                            startWorking,
                                          ),
                                      createdAt: null,
                                      updatedAt: null,
                                    ),
                                  );
                                  if (result.success! == true) {
                                    Navigator.pop(context, true);
                                  }
                                } else {
                                  final result = await widget.bloc.updateteacher(
                                    TeacherEntity(
                                      id: widget.teacher!.id!,
                                      firstName: firstNameController.text,
                                      lastName: lastNameController.text,
                                      fullName:
                                          '${lastNameController.text} ${firstNameController.text}',
                                      email: emailController.text,
                                      gender: gender == "Male" ? 0 : 1,
                                      dateOfBirth: DateFormatter.formatDate(
                                        birthDate,
                                      ),
                                      address: addressController.text,
                                      phoneNumber: phoneNumberController.text,
                                      startWorkingDate:
                                          DateFormatter.formatDate(
                                            startWorking,
                                          ),
                                      createdAt: null,
                                      updatedAt: null,
                                    ),
                                  );
                                  if (result.success! == true) {
                                    Navigator.pop(context, true);
                                  }
                                }
                                // Close main dialog
                              },
                              child: Text("OK"),
                            ),
                          ],
                        ),
                  );
                }
              },
              child: Text(widget.teacher != null ? "Update" : "Create"),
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
      mainAxisSize: MainAxisSize.max,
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
              if (value == null || value.isEmpty) {
                return "This field is required";
              }
              final hasNumber = RegExp(r'\d').hasMatch(value);
              if (hasNumber) {
                return "Name must not contain numbers";
              }
              final regex = RegExp(r"^[a-zA-Z0-9\s]+$");
              if (!regex.hasMatch(value)) {
                return 'No special characters';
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
              if (value == null || value.isEmpty) {
                return "This field is required";
              }
              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
              if (!emailRegex.hasMatch(value.trim())) {
                return 'Please enter a valid email address';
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
          width: sizeWidth,
          leadingIcon: Icon(Icons.transgender),
          dropdownMenuEntries:
              items.map((e) => DropdownMenuEntry(value: e, label: e)).toList(),
          onSelected: (value) => onChanged(value!),
        ),
      ],
    );
  }

  Widget _dropdownDepartment(double sizeWidth) {
    return StreamBuilder<BaseEntity<PaginatedEntity<DepartmentEntity>>>(
      stream: widget.bloc.listDepartmentStream,
      builder: (context, snapshot) {
        final data = snapshot.data?.data?.data ?? [];
        if (data.isEmpty) {
          return _titleWithHint("Department name", "No Department available");
        }

        valueDepartment ??= data.first.id;
        widget.bloc.updateValueDepartment(valueDepartment!);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleWidget("Department name"),
            SizedBox(height: 10),
            DropdownMenu<int>(
              menuHeight: 400,
              leadingIcon: Icon(Icons.apartment),
              initialSelection: valueDepartment,
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              width: sizeWidth,
              dropdownMenuEntries:
                  data
                      .map(
                        (e) => DropdownMenuEntry(value: e.id!, label: e.name!),
                      )
                      .toList(),
              onSelected: (value) {
                setState(() => valueDepartment = value);
                widget.bloc.updateValueDepartment(value!);
              },
              hintText: "Select Department",
            ),
          ],
        );
      },
    );
  }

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
    return Text('$title:', style: AppTextStyles.lable);
  }
}

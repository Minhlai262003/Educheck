class TeacherRequest {
  final String? firstName;
  final String? lastName;
  final String? email;
  final int? gender;
  final String? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final int? departmentId;
  final String? startWorkingDate;

  TeacherRequest({
    this.firstName,
    this.lastName,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.address,
    this.phoneNumber,
    this.departmentId,
    this.startWorkingDate,
  });

  factory TeacherRequest.fromJson(Map<String, dynamic> json) {
    return TeacherRequest(
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      gender: json['gender'],
      dateOfBirth: json['date_of_birth'],
      address: json['address'],
      phoneNumber: json['phone_number'],
      departmentId: json['department_id'],
      startWorkingDate: json['start_working_date'],
    );
  }

  Map<String, dynamic> toJson() => {
    'first_name': firstName,
    'last_name': lastName,
    'email': email,
    'gender': gender,
    'date_of_birth': dateOfBirth,
    'address': address,
    'phone_number': phoneNumber,
    'department_id': departmentId,
    'start_working_date': startWorkingDate,
  };
}

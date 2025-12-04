class StudentRequest {
  final String firstName;
  final String lastName;
  final String email;
  final int gender;
  final String dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final String enrollmentDate;
  final String graduationDate;
  final int majorId;
  final int classId;

  StudentRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
    required this.dateOfBirth,
    required this.address,
    required this.phoneNumber,
    required this.enrollmentDate,
    required this.graduationDate,
    required this.majorId,
    required this.classId,
  });

  factory StudentRequest.fromJson(Map<String, dynamic> json) {
    return StudentRequest(
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      gender: json['gender'],
      dateOfBirth: json['date_of_birth'],
      address: json['address'],
      phoneNumber: json['phone_number'],
      enrollmentDate: json['enrollment_date'],
      graduationDate: json['graduation_date'],
      majorId: json['major_id'],
      classId: json['classes_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'gender': gender,
      'date_of_birth': dateOfBirth,
      'address': address,
      'phone_number': phoneNumber,
      'enrollment_date': enrollmentDate,
      'graduation_date': graduationDate,
      'major_id': majorId,
      'classes_id': classId,
    };
  }
}

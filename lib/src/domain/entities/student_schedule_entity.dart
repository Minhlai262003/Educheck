class StudentScheduleEntity {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? email;
  final int? gender;
  final DateTime? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final int? status;
  final bool? hasAttended;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  StudentScheduleEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.address,
    this.phoneNumber,
    this.status,
    this.hasAttended,
    this.createdAt,
    this.updatedAt,
  });
}

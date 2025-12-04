class UserEntity {
  final int id;
  final String? firstName;
  final String? lastName;
  final String fullName;
  final String email;
  final int? gender;
  final String? dateOfBirth;
  final String? phoneNumber;
  final String? address;
  final int role;
  final String? createdAt;
  final String updatedAt;

  UserEntity({
    required this.id,
    this.firstName,
    this.lastName,
    required this.fullName,
    required this.email,
    this.gender,
    this.dateOfBirth,
    this.phoneNumber,
    this.address,
    required this.role,
    this.createdAt,
    required this.updatedAt,
  });
}
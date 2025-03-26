class User {
  final String firstName;
  final String lastName;
  final int partnerId;
  final String phoneNumber;
  final String nationalEqamaNumber;
  final int morniUserId;
  final String userType;
  final String updatedAt;
  final String createdAt;
  final int id;

  User({
    required this.firstName,
    required this.lastName,
    required this.partnerId,
    required this.phoneNumber,
    required this.nationalEqamaNumber,
    required this.morniUserId,
    required this.userType,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json['first_name'],
      lastName: json['last_name'],
      partnerId: json['partner_id'],
      phoneNumber: json['phone_number'],
      nationalEqamaNumber: json['national_eqama_number'],
      morniUserId: json['morni_user_id'],
      userType: json['user_type'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      id: json['id'],
    );
  }
}
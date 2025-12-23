class User {
  final String? firstName;
  final String? lastName;
  final int? partnerId;
  final String? phoneNumber;
  final String? nationalEqamaNumber;
  final int? morniUserId;
  final String? userType;
  final String? updatedAt;
  final String? createdAt;
  final int? id;

  User({
    this.firstName,
    this.lastName,
    this.partnerId,
    this.phoneNumber,
    this.nationalEqamaNumber,
    this.morniUserId,
    this.userType,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json['first_name']?.toString(),
      lastName: json['last_name']?.toString(),
      partnerId: json['partner_id'] is int ? json['partner_id'] : int.tryParse(json['partner_id']?.toString() ?? ""),
      phoneNumber: json['phone_number']?.toString(),
      nationalEqamaNumber: json['national_eqama_number']?.toString(),
      morniUserId: json['morni_user_id'] is int ? json['morni_user_id'] : int.tryParse(json['morni_user_id']?.toString() ?? ""),
      userType: json['user_type']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      createdAt: json['created_at']?.toString(),
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ""),
    );
  }
}

class Vehicle {
  Vehicle({
    required this.id,
    required this.sellerOrderId,
    required this.registrationType,
    required this.vehicleTypeId,
    required this.slugEn,
    required this.slugAr,
    required this.price,
    required this.vinNumber,
    required this.year,
    required this.doors,
    required this.categoryId,
    required this.makeId,
    required this.modelId,
    required this.gradeId,
    required this.transmissionId,
    required this.bodyTypeId,
    required this.colorId,
    required this.gearBoxTypeId,
    required this.sequenceNumber,
    required this.ownerId,
    required this.payload,
    required this.cylinder,
    required this.engineNumber,
    required this.plateNumber,
    required this.plateType,
    required this.policyNumber,
    required this.policyType,
    required this.claimNumber,
    required this.featuredImageId,
    required this.lockedAt,
    required this.customCardIssueDate,
    required this.customCardNumber,
    required this.source,
    required this.weight,
    required this.odometer,
    required this.trim,
    required this.warrantyCondition,
    required this.warrantyEndDate,
    required this.vehicleConditionId,
    required this.numberOfKeys,
    required this.numberOfAccidents,
    required this.numberOfPreviousOwners,
    required this.carChangesAndAdditions,
    required this.statusId,
    required this.registrationLicenseExpiryDate,
    required this.load,
    required this.createdAt,
    required this.title,
    required this.description,
    required this.featuredImage,
    required this.color,
    required this.bodyType,
    required this.gearBoxType,
    required this.makeName,
    required this.modelName,
  });

  final int? id;
  final int? sellerOrderId;
  final String? registrationType;
  final int? vehicleTypeId;
  final dynamic slugEn;
  final dynamic slugAr;
  final dynamic price;
  final String? vinNumber;
  final int? year;
  final int? doors;
  final dynamic categoryId;
  final int? makeId;
  final int? modelId;
  final dynamic gradeId;
  final dynamic transmissionId;
  final int? bodyTypeId;
  final int? colorId;
  final dynamic gearBoxTypeId;
  final String? sequenceNumber;
  final String? ownerId;
  final dynamic payload;
  final int? cylinder;
  final dynamic engineNumber;
  final String? plateNumber;
  final dynamic plateType;
  final String? policyNumber;
  final String? policyType;
  final String? claimNumber;
  final int? featuredImageId;
  final DateTime? lockedAt;
  final dynamic customCardIssueDate;
  final dynamic customCardNumber;
  final dynamic source;
  final int? weight;
  final String? odometer;
  final dynamic trim;
  final String? warrantyCondition;
  final dynamic warrantyEndDate;
  final int? vehicleConditionId;
  final dynamic numberOfKeys;
  final dynamic numberOfAccidents;
  final dynamic numberOfPreviousOwners;
  final dynamic carChangesAndAdditions;
  final int? statusId;
  final dynamic registrationLicenseExpiryDate;
  final int? load;
  final DateTime? createdAt;
  final String? title;
  final dynamic description;
  final String? featuredImage;
  final String? color;
  final String? bodyType;
  final String? gearBoxType;
  final String? makeName;
  final String? modelName;

  factory Vehicle.fromJson(Map<String, dynamic> json){
    return Vehicle(
      id: json["id"],
      sellerOrderId: json["seller_order_id"],
      registrationType: json["registration_type"],
      vehicleTypeId: json["vehicle_type_id"],
      slugEn: json["slug_en"],
      slugAr: json["slug_ar"],
      price: json["price"],
      vinNumber: json["vin_number"]?.toString(),
      year: json["year"],
      doors: json["doors"],
      categoryId: json["category_id"],
      makeId: json["make_id"],
      modelId: json["model_id"],
      gradeId: json["grade_id"],
      transmissionId: json["transmission_id"],
      bodyTypeId: json["body_type_id"],
      colorId: json["color_id"],
      gearBoxTypeId: json["gear_box_type_id"],
      sequenceNumber: json["sequence_number"]?.toString(),
      ownerId: json["owner_id"]?.toString(),
      payload: json["payload"],
      cylinder: json["cylinder"],
      engineNumber: json["engine_number"],
      plateNumber: json["plate_number"]?.toString(),
      plateType: json["plate_type"],
      policyNumber: json["policy_number"],
      policyType: json["policy_type"],
      claimNumber: json["claim_number"],
      featuredImageId: json["featured_image_id"],
      lockedAt: DateTime.tryParse(json["locked_at"] ?? ""),
      customCardIssueDate: json["custom_card_issue_date"],
      customCardNumber: json["custom_card_number"],
      source: json["source"],
      weight: json["weight"],
      odometer: json["odometer"]?.toString(),
      trim: json["trim"],
      warrantyCondition: json["warranty_condition"],
      warrantyEndDate: json["warranty_end_date"],
      vehicleConditionId: json["vehicle_condition_id"],
      numberOfKeys: json["number_of_keys"],
      numberOfAccidents: json["number_of_accidents"],
      numberOfPreviousOwners: json["number_of_previous_owners"],
      carChangesAndAdditions: json["car_changes_and_additions"],
      statusId: json["status_id"],
      registrationLicenseExpiryDate: json["registration_license_expiry_date"],
      load: json["load"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      title: json["title"],
      description: json["description"],
      featuredImage: json["featured_image"],
      color: json["color"],
      bodyType: json["body_type"],
      gearBoxType: json["gearBoxType"],
      makeName: json["make_name"],
      modelName: json["model_name"],
    );
  }

}

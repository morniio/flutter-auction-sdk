class Towing {
  int? sellerOrderId;
  double? lat;
  double? long;
  String? address;
  String? arrivalDate;
  String? category;
  int? userId;
  String? status;
  bool? phoneNumber;
  String? createdAt;
  int? id;

  Towing(
      {this.sellerOrderId,
        this.lat,
        this.long,
        this.address,
        this.arrivalDate,
        this.category,
        this.userId,
        this.status,
        this.phoneNumber,
        this.createdAt,
        this.id});

  Towing.fromJson(Map<String, dynamic> json) {
    sellerOrderId = json['seller_order_id'];
    lat = json['lat'];
    long = json['long'];
    address = json['address'];
    arrivalDate = json['arrival_date'];
    category = json['category'];
    userId = json['user_id'];
    status = json['status'];
    phoneNumber = json['phone_number'];
    createdAt = json['created_at'];
    id = json['id'];
  }
}
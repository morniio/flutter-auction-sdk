class TowingParam {
  final int sellerOrderId;
  final double lat;
  final double long;
  final String address;
  final DateTime arrivalDate;

  TowingParam({
    required this.sellerOrderId,
    required this.lat,
    required this.long,
    required this.address,
    required this.arrivalDate,
  });

  factory TowingParam.fromJson(Map<String, dynamic> json) {
    return TowingParam(
      sellerOrderId: json['seller_order_id'],
      lat: json['lat'],
      long: json['long'],
      address: json['address'],
      arrivalDate: DateTime.parse(json['arrival_date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'seller_order_id': sellerOrderId,
      'lat': lat,
      'long': long,
      'address': address,
      'arrival_date': arrivalDate.toIso8601String(),
    };
  }
}
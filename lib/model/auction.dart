import 'order.dart';

class Auction {
  final int id;
  final int? sellerOrderId;
  final int? roundId;
  final DateTime? startDate;
  final int? startValue;
  final int? statusId;
  final int? maxBidStep;
  final int? maxBidRecurrence;
  final String? type;
  final DateTime? currentTime;
  final String? status;
  final int? totalBids;
  final int currentBidStep;
  final int highestBid;
  final double totalPrice;
  final DateTime? endDate;
  final dynamic paymentStatus;
  final Order? order;

  Auction({
    required this.id,
    this.sellerOrderId,
    this.roundId,
    this.startDate,
    this.startValue,
    this.statusId,
    this.maxBidStep,
    this.maxBidRecurrence,
    this.type,
    this.currentTime,
    this.status,
    this.totalBids,
    required this.currentBidStep,
    required this.highestBid,
    required this.totalPrice,
    this.endDate,
    this.paymentStatus,
    this.order,
  });

  factory Auction.fromJson(Map<String, dynamic> json) {
    return Auction(
      id: json["id"],
      sellerOrderId: json["seller_order_id"],
      roundId: json["round_id"],
      startDate: DateTime.tryParse(json["start_date"] ?? ""),
      startValue: json["start_value"],
      statusId: json["status_id"],
      maxBidStep: json["max_bid_step"],
      maxBidRecurrence: json["max_bid_recurrence"],
      type: json["type"],
      currentTime: json["current_time"] != null ? DateTime.tryParse(json["current_time"] ?? "") : null,
      status: json["status"],
      totalBids: json["total_bids"],
      currentBidStep: json["current_bid_step"],
      highestBid: json["highest_bid"],
      totalPrice: (json["total_price"] as num?)?.toDouble() ?? 0.0,
      endDate: json["end_date"] != null ? DateTime.tryParse(json["end_date"] ?? "") : null,
      paymentStatus: json["payment_status"],
      order: json["order"] == null ? null : Order.fromJson(json["order"]),
    );
  }
}





class Yard {
  Yard({
    required this.id,
    required this.addressEn,
    required this.addressAr,
    required this.lat,
    required this.long,
    required this.previewEn,
    required this.previewAr,
    required this.capacity,
    required this.createdAt,
    required this.name,
    required this.address,
  });

  final int? id;
  final String? addressEn;
  final dynamic addressAr;
  final String? lat;
  final String? long;
  final String? previewEn;
  final String? previewAr;
  final int? capacity;
  final DateTime? createdAt;
  final String? name;
  final String? address;

  factory Yard.fromJson(Map<String, dynamic> json){
    return Yard(
      id: json["id"],
      addressEn: json["address_en"],
      addressAr: json["address_ar"],
      lat: json["lat"]?.toString(),
      long: json["long"]?.toString(),
      previewEn: json["preview_en"],
      previewAr: json["preview_ar"],
      capacity: json["capacity"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      name: json["name"],
      address: json["address"],
    );
  }

}

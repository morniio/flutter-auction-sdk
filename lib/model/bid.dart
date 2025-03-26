class Bid {
  final int userId;
  final int isHighest;
  final int amount;
  final String totalAmount;
  final int auctionId;
  final int bidCount;
  final DateTime createdAt;
  final int id;
  final String name;
  final DateTime date;

  Bid({
    required this.userId,
    required this.isHighest,
    required this.amount,
    required this.totalAmount,
    required this.auctionId,
    required this.bidCount,
    required this.createdAt,
    required this.id,
    required this.name,
    required this.date,
  });

  factory Bid.fromJson(Map<String, dynamic> json) =>
      Bid(
        userId: json['user_id'] as int,
        isHighest: json['is_highest'] as int,
        amount: json['amount'] as int,
        totalAmount: json['total_amount'] as String,
        auctionId: json['auction_id'] as int,
        bidCount: json['bid_count'] as int,
        createdAt: DateTime.parse(json['created_at'] as String),
        id: json['id'] as int,
        name: json['name'] as String,
        date: DateTime.parse(json['date'] as String),
      );
}
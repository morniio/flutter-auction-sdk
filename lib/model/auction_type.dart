enum AuctionType {
  comingAuctions,
  activeAuctions,
  myAuctions,
  myAuctionsHistory,
  winner;

  String get toApiString {
    switch (this) {
      case AuctionType.comingAuctions:
        return 'coming_auctions';
      case AuctionType.activeAuctions:
        return 'active_auctions';
      case AuctionType.myAuctions:
        return 'my_auctions';
      case AuctionType.myAuctionsHistory:
        return 'my_auctions_history';
      case AuctionType.winner:
        return 'winner';
    }
  }
}

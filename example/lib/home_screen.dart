import 'dart:math';

import 'package:auction/model/auction.dart';
import 'package:auction/model/auction_type.dart';
import 'package:auction/model/towing_param.dart';
import 'package:auction/service/connection.dart';
import 'package:flutter/material.dart';

import 'image_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  ApiService apiService = ApiService();
  List<dynamic> _items = [];
  int _page = 1;
  bool _hasMore = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    _loadInitialItems();
  }

  Future<void> _loadInitialItems() async {
    try {
      final api = await apiService.getAuctions(
        AuctionType.activeAuctions,
        0,
        2,
      );
      print(api.message);
      if (api.data == null) return;
      setState(() {
        _items = api.data!;
        _page = 1;
      });
    } catch (e) {
      setState(() => _errorMessage = e.toString());
    }
  }

  Future<void> _loadMoreItems() async {
    if (_isLoading || !_hasMore) return;

    setState(() => _isLoading = true);

    try {
      final newApi = await apiService.getAuctions(
        AuctionType.activeAuctions,
        _page,
        1,
      );
      if (newApi.data == null) return;
      setState(() {
        _isLoading = false;
        _page++;
        _items.addAll(newApi.data!);
        _hasMore = newApi.data!.isNotEmpty;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _errorMessage != null
        ? Center(child: Text('Error: $_errorMessage'))
        : Center(
          child: Container(
            color: Colors.white,
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _items.length + (_hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (_items.isEmpty) {
                  return Center(child: Text("No auctions available"));
                }
                if (index == 0) {
                  return Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 18.0),
                        child: ElevatedButton(
                          onPressed: () async {
                            final myAuctionsResponse = await apiService
                                .getAuctions(AuctionType.myAuctions, 0, 1);
                            print(myAuctionsResponse.data?.length);
                          },
                          child: Text("myAuction"),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 18.0),
                        child: ElevatedButton(
                          onPressed: () async {
                            final userResponse =
                                await apiService.getUser();
                            print('qqqqqqq ${userResponse.data?.id}');
                          },
                          child: Text("get user"),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 18.0),
                        child: ElevatedButton(
                          onPressed: () async {
                            Map<String, dynamic> jsonData = {
                              'seller_order_id': 1985,
                              'lat': 24.65212,
                              'long': 46.8664,
                              'address': 'Amman',
                              'arrival_date': '2025-03-29 10:39:18',
                            };
                            TowingParam order = TowingParam.fromJson(jsonData);
                            final towingRequest = await apiService.requestTowing(order);
                            print(towingRequest.message);
                          },
                          child: Text("towing request"),
                        ),
                      ),
                      ImagePickerWidget(
                        onImagePicked: (file) async {
                          var userUpdateResponse = await apiService.updateUser(6, file, null);
                          print(userUpdateResponse.data);
                        },
                        title: "upload Licenses",
                      ),
                      ImagePickerWidget(
                        onImagePicked: (file) async {
                          var payResponse = await apiService.pay(18919,37540.0, file);
                          print(payResponse.message);
                        },
                        title: "pay",
                      ),
                      AuctionListItem(
                        item: _items[index],
                        onAuctionPress: (id) async {
                          final auctionResponse = await apiService.getAuction(
                            id,
                          );
                          print(auctionResponse);
                        },
                        onPress: (id, amount) async {
                          final bidResponse = await apiService.bid(id, amount);
                          print(bidResponse.message);
                        },
                      ),
                    ],
                  );
                }
                if (index >= _items.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(),
                  );
                }
                return AuctionListItem(
                  item: _items[index],
                  onAuctionPress: (id) async {
                    final auctionResponse = await apiService.getAuction(id);
                    print(auctionResponse);
                  },
                  onPress: (id, amount) async {
                    final i = await apiService.bid(id, amount);
                    print(i.message);
                  },
                );
              },
            ),
          ),
        );
  }
}

class AuctionListItem extends StatelessWidget {
  final Auction item;
  final Function(int, int) onPress;
  final Function(int) onAuctionPress;

  const AuctionListItem({
    super.key,
    required this.item,
    required this.onPress,
    required this.onAuctionPress,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        color: Colors.white70,
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        padding: const EdgeInsets.symmetric(vertical: 18.0),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                try {
                  onAuctionPress(item.id);
                } catch (e) {
                  print(e);
                }
              },
              child: ListTile(
                title: Text(item.order?.vehicle?.title ?? "null"),
                leading: Image.network(item.order?.featuredImage?.url ?? ""),
                subtitle: Text("price : ${item.totalPrice}"),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                try {
                  onPress(item.id, item.highestBid + item.currentBidStep);
                } catch (e) {
                  print(e);
                }
              },
              child: Text("bid"),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:auction/model/language.dart';
import 'package:auction/service/initialization.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  MorniService.init("http://127.0.0.1:8000", "10|YgGARjfiZmNRfN8Y4lYiqNpkKjkTL2Pgra9K7Bfq58d87280", Language.en);
  runApp(AuctionApp());
}

class AuctionApp extends StatelessWidget {
  const AuctionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auction App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}

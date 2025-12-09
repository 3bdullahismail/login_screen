import 'package:flutter/material.dart';

class CardView extends StatelessWidget {
  final String url;
  final String name;
  final double price;

  String? iteamData;
  CardView({
    super.key,

    this.iteamData,
    required this.name,
    required this.price,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 280,
      color: Colors.red,
      child: Column(
        children: [Text(name), Text(price.toString()), Image.network(url)],
      ),
    );
  }
}

import 'package:flutter/material.dart';

const Color midnightBlue = Color(0xFF0F3C65);

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item["title"]),
        backgroundColor: midnightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(item["desc"]),
      ),
    );
  }
}
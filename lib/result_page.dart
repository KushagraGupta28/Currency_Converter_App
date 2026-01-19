import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final double amount;

  const ResultPage({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Converted Amount")),
      body: Center(
        child: Text(
          "INR ₹ $amount",
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

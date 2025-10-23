import 'package:bussiness_code/data/models/card_model.dart';
import 'package:flutter/material.dart';

class CardDetailsScreen extends StatelessWidget {
  final CardModel card;
  const CardDetailsScreen({super.key, required this.card});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(card.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 3,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(card.name,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(card.title),
                const Divider(),
                Text("Email: ${card.email}"),
                Text("Phone: ${card.phone}"),
                Text("Website: ${card.website}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

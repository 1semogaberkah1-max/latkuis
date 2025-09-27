import 'package:flutter/material.dart';
import 'package:olah_data/Data/game_store_data.dart';

class GameDetailPage extends StatelessWidget {
  final int index;
  const GameDetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final game = gameList[index]; // langsung ambil dari data yang ada

    return Scaffold(
      appBar: AppBar(title: Text(game.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(game.imageUrls[0]),
            SizedBox(height: 12),
            Text(game.name,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Price: ${game.price}",
                style: TextStyle(color: Colors.green, fontSize: 16)),
            SizedBox(height: 8),
            Text("Release Date: ${game.releaseDate}"),
            Text("Rating: ${game.reviewAverage} ⭐"),
            Text("Reviews: ${game.reviewCount}"),
            SizedBox(height: 12),
            Text(game.about),
            SizedBox(height: 12),
            Wrap(
              spacing: 6,
              children: game.tags.map((tag) => Chip(label: Text(tag))).toList(),
            ),
            SizedBox(height: 12),
            Text(
              game.linkStore,
              style: TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

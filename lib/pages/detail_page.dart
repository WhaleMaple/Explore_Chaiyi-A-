import 'package:flutter/material.dart';
import '../models/travel_spot.dart';
import '../data/app_state.dart';

class DetailPage extends StatelessWidget {
  final TravelSpot spot;
  const DetailPage({super.key, required this.spot});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(spot.name)),
      body: ListView(
        children: [
          Image.network(spot.imageUrl, height: 230, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(spot.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Chip(label: Text(spot.type)),
                const SizedBox(height: 12),
                Text(spot.description, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          addSpot(tripSpots, spot);
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('已加入我的行程')));
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('加入行程'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ValueListenableBuilder<List<TravelSpot>>(
                      valueListenable: favoriteSpots,
                      builder: (context, favorites, _) {
                        final liked = favorites.any((item) => item.name == spot.name);
                        return IconButton.filledTonal(
                          onPressed: () => toggleSpot(favoriteSpots, spot),
                          icon: Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : null),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/travel_spot.dart';
import '../data/app_state.dart';
import '../pages/detail_page.dart';

class SpotCard extends StatelessWidget {
  final TravelSpot spot;
  const SpotCard({super.key, required this.spot});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(spot: spot))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(spot.imageUrl, height: 145, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(spot.name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(spot.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  ValueListenableBuilder<List<TravelSpot>>(
                    valueListenable: favoriteSpots,
                    builder: (context, favorites, _) {
                      final liked = favorites.any((item) => item.name == spot.name);
                      return IconButton(
                        onPressed: () => toggleSpot(favoriteSpots, spot),
                        icon: Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : null),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

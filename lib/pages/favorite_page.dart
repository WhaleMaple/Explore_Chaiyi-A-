import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/travel_spot.dart';
import '../widgets/spot_card.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<TravelSpot>>(
      valueListenable: favoriteSpots,
      builder: (context, favorites, _) => Scaffold(
        appBar: AppBar(title: const Text('我的收藏')),
        body: favorites.isEmpty
            ? const Center(child: Text('尚未收藏景點或美食'))
            : ListView(padding: const EdgeInsets.all(16), children: favorites.map((spot) => SpotCard(spot: spot)).toList()),
      ),
    );
  }
}
